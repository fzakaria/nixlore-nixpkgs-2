From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: To get this archive, you need to download it!
Date: Fri, 30 Dec 2022 15:25:27 +0000
Message-ID: <208140.c1367971178@nixpkgs.nixlore.dev>
In-Reply-To: <208140@nixpkgs.nixlore.dev>
References: <208140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208140#issuecomment-1367971178
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can definitely understand the frustration from this being a meaningless failure from `nixpkgs-review`, but I still think there is value in packaging software that is not publicly available for download. It improves the user experience for those who intend to use the application, derivations outside of official channels are always gonna be less accessible.

 `requireFile` is a necessary evil sometimes and should be avoided if possible. This reflects its usage in nixpkgs and in particular the `snapdragon-profiler` derivation. As suggested earlier, I would advise to ignore failures related to it.
