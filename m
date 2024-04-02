From: "NateWright" <NateWright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Empty Files on chunked uploads
Date: Tue, 02 Apr 2024 19:04:39 +0000
Message-ID: <252980.c2032846340@nixpkgs.nixlore.dev>
In-Reply-To: <252980@nixpkgs.nixlore.dev>
References: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980#issuecomment-2032846340
X-GitHub-Login: NateWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can we add this as an option?
I am having a similar issue between Nextcloud and Photoprism. This is a know issue and is resolved with fastcgi_buffering. There docs point to this issue as the fix.
https://docs.photoprism.app/user-guide/settings/sync/
https://github.com/photoprism/photoprism/issues/443
