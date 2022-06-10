From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Games Launcher Cannot see other installed protons, nor use proton
Date: Fri, 10 Jun 2022 22:31:51 +0000
Message-ID: <171077.c1152780115@nixpkgs.nixlore.dev>
In-Reply-To: <171077@nixpkgs.nixlore.dev>
References: <171077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171077#issuecomment-1152780115
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would make sense. I think that when you package AppImages, it wraps the application in a FHS environment, so now that I have set that up with the .deb (on the NUR case), it is not wrapped anymore. I can try to rewrite the current setup and post it here, and if you want to test it, that would be great.
