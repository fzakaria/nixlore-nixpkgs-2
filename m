From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Thu, 31 Dec 2020 08:47:14 +0000
Message-ID: <92708.c752892453@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-752892453
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreeImage uses the headers for some features.

木, 12月 31, 2020 at 08:01, Jörg Thalheim <notifications@github.com> が送信：

> @Mic92 commented on this pull request.
>
> ---------------------------------------------------------------
>
> In [pkgs/development/libraries/libtiff/headers.patch](https://github.com/NixOS/nixpkgs/pull/92708#discussion_r550422939):
>
>> ++  tiffiop.h
> ++  ${CMAKE_CURRENT_BINARY_DIR}/tif_config.h
> ++  tif_dir.h
>
> What are these headers used for?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/92708#pullrequestreview-560287310), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AFINPUF3LNFETZVOTCIVAKDSXQVWJANCNFSM4OUPNBVA).
