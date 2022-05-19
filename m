From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 22:18:13 +0000
Message-ID: <161098.rc877583413@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873620145@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873620145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r877583413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -217,6 +251,7 @@ let
>      downloadPage = str;
>      changelog = either (listOf str) str;
>      license = either (listOf lib.types.attrs) (either lib.types.attrs str);
> +    sourceProvenance = either (listOf lib.types.attrs) (either lib.types.attrs str);

> My time is and attention is limited at the moment and I'm finding it hard to keep up with the discussion enough to do it justice.

@risicle, one of the reasons why I use github's "suggest changes" feature is to make it very very easy for you to integrate them.  Just two mouse clicks.

If you don't have time for that, you will need to close this PR and I will reopen it and take responsibility for carrying it across the finish line.

Github does not have any way to reassign pull requests.
