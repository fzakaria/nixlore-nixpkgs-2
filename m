From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Mon, 09 Aug 2021 06:15:18 +0000
Message-ID: <114456.c894975238@nixpkgs.nixlore.dev>
In-Reply-To: <114456@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#issuecomment-894975238
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash it seems you have addressed all review comments, there's a small merge conflict now. 

As for:

> but some plugins are limited (searchguard goes up to 7.12.1, lemmagen goes up to 7.12). I don't know what's best here: to hold back elasticsearch, or to keep the maximum plugin compatibility.

It seems not too many plugins are incompatible. I think you should update elasticsearch to the latest, and mark these plugins as broken for elasticsearch 7.3, as done here:

https://github.com/NixOS/nixpkgs/blob/3d72b0b6b0ff8a4cd46ebad0382d8d06d7255e95/pkgs/servers/search/elasticsearch/plugins.nix#L38-L41
