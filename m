From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Thu, 12 Oct 2023 08:57:06 +0000
Message-ID: <255776.c1759208655@nixpkgs.nixlore.dev>
In-Reply-To: <255776@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#issuecomment-1759208655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to also do a 404 here: https://nixos-wiki.thalheim.io/w/skins/Vector/resources/common/images/search.svg
You can debug these types issues by using `strace -p <nginx-pid> -e openat,stat`
