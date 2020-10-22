From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: unstable-2019-07-25 -> 0.8.0
Date: Thu, 22 Oct 2020 07:56:25 +0000
Message-ID: <99021.c714306728@nixpkgs.nixlore.dev>
In-Reply-To: <99021@nixpkgs.nixlore.dev>
References: <99021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99021#issuecomment-714306728
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per the [changelog](https://libcbor.readthedocs.io/en/v0.8.0/changelog.html), we need `-DBUILD_SHARED_LIBS=on` in `cmakeFlags`. Also it looks like we no longer need to disable lto since 0.7.0.

Addresed in e8ba9cd295e033b4ed51f4c17c63577bc59cc95d
