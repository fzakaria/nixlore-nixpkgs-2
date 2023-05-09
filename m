From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Tue, 09 May 2023 14:59:18 +0000
Message-ID: <188002.c1540309570@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1540309570
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compressMimeTypes` seems to have `application/javascript` missing, which is a shame since a lot of text is javascript :)

And `compressMimeTypes` could've been an option too (to fix/adjust things like these) - for now to fix this for me it seems that I have to override gzip_types and the like manually

edit:
> Updated mime-types. Replaced:
> 
> - application/javascript to text/javascript;
> - application/rss+xml to application/x-rss+xml;

huh, but why? I don't seem to find any context that I can understand about this here.
And currently my nginx server does not compress js files, and their Content-Type is `application/javascript` ¯\\\_(ツ)_/¯
