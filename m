From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add qtwayland as dependency
Date: Tue, 14 Nov 2023 11:34:50 +0000
Message-ID: <249937.c1810038321@nixpkgs.nixlore.dev>
In-Reply-To: <249937@nixpkgs.nixlore.dev>
References: <249937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249937#issuecomment-1810038321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm an outsider therefore may be misinformed, but it seems that this is
done for QT6 in an attempt to reduce closure size.  (But then the
maintainers have to add them back in package definitions... I'm confused)

ajs124 ***@***.***> writes:

>  QT5 programs in Nix have qtwayland bundled due to historical reasons.
>
> oh. but why not do the same for qt6? where/why was that decision made? so programs without wayland support don't have it
> unnecessarily?
>
> sounds like someone should go through the qt6 apps in nixpkgs and check if they're actually running with wayland natively then.
>
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you commented.
