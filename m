From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio 15.0
Date: Tue, 07 Dec 2021 05:11:43 +0000
Message-ID: <142546.c987574840@nixpkgs.nixlore.dev>
In-Reply-To: <142546@nixpkgs.nixlore.dev>
References: <142546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142546#issuecomment-987574840
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hacked this together based off of yours. I'm fairly sure this works, though it's in no way clean but as far as I can tell it mostly works for me?? I noticed some popping and I'm not sure if that's a config issue or just a bug with pulseaudio 15.0. 
Somebody else who's better at packaging for nix and cares about making it clean can use this as a launch point if they want. 

https://gist.github.com/kero0/13cf1b1af40b5f7e4df29ad35a7cd9bd

Edit: BTW the wrap error is because you were missing `tcp_wrappers`
