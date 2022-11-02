From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 1.1.1 -> 1.1.2
Date: Wed, 02 Nov 2022 09:47:07 +0000
Message-ID: <196801.c1299954439@nixpkgs.nixlore.dev>
In-Reply-To: <196801@nixpkgs.nixlore.dev>
References: <196801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196801#issuecomment-1299954439
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside: I use [unrar-wrapper](https://search.nixos.org/packages?channel=unstable&show=unrar-wrapper&from=0&size=50&sort=relevance&type=packages&query=unrar) which has the free `unar` stand in place for the unfree `unrar` and it seems to work fine

`bazarr = prev.bazarr.override { unrar = prev.unrar-wrapper; };`

Probably not something we should do by default until the bazarr maintainers say it's supported but since unrar being unfree was mentioned I thought I'd post this :)
