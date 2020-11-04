From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package "vistafonts" fails sha1 check
Date: Wed, 04 Nov 2020 11:33:40 +0000
Message-ID: <102450.c721679849@nixpkgs.nixlore.dev>
In-Reply-To: <102450@nixpkgs.nixlore.dev>
References: <102450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102450#issuecomment-721679849
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had another look at the downloaded file. Not only is it stored on archive.org, but also there is no indication that it was modified in recent years. I am not a Nix expert, but I'd say that some bits and pieces are considered in the computation of the hash that don't belong there.
