From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Sat, 17 Oct 2020 16:59:18 +0000
Message-ID: <100086.c711046724@nixpkgs.nixlore.dev>
In-Reply-To: <100086@nixpkgs.nixlore.dev>
References: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086#issuecomment-711046724
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314  I confirm that the error is resolved by adding 'lmodern' to fonts.fonts in configuration.nix. I wonder if this could be implemented to be resolved automatically when installing the package xetexfontinfo which requires it. I haven't tried the suggestion by @newkozlukov, as the simple change did the job.
