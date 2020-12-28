From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydron: unstable-2019-02-17 -> 3.0.4
Date: Mon, 28 Dec 2020 16:35:48 +0000
Message-ID: <107810.c751777733@nixpkgs.nixlore.dev>
In-Reply-To: <107810@nixpkgs.nixlore.dev>
References: <107810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107810#issuecomment-751777733
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That reminds me, you may want to reference this PR.
[#67666](https://github.com/NixOS/nixpkgs/pull/67666)

‐‐‐‐‐‐‐ Original Message ‐‐‐‐‐‐‐
On Monday, December 28th, 2020 at 10:32 AM, Sandro <notifications@github.com> wrote:

> @SuperSandro2000 commented on this pull request.
>
> ---------------------------------------------------------------
>
> In [pkgs/servers/hydron/default.nix](https://github.com/NixOS/nixpkgs/pull/107810#discussion_r549408193):
>
>> @@ -1,17 +1,18 @@
>  { stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, ffmpeg-full, graphicsmagick
>  , quicktemplate, go-bindata, easyjson }:
>
> -buildGoPackage {
> -  pname = "hydron-unstable";
> -  version = "2019-02-17";
> +buildGoPackage rec {
>
> Can we use buildGoModule?
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/107810#pullrequestreview-559215139), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AHIGUHFMJNCO2WDKEBHYEB3SXCXLDANCNFSM4VMGA5LA).
