From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 19:52:30 +0000
Message-ID: <161098.rc877478107@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873620145@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873620145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r877478107
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -217,6 +251,7 @@ let
>      downloadPage = str;
>      changelog = either (listOf str) str;
>      license = either (listOf lib.types.attrs) (either lib.types.attrs str);
> +    sourceProvenance = either (listOf lib.types.attrs) (either lib.types.attrs str);

> It is much easier to add more options later than to remove options.

My point is it might be better to not merge this PR _at all_, in favour of an improved one that you two appear to be discussing productively. My time is and attention is limited at the moment and I'm finding it hard to keep up with the discussion enough to do it justice.
