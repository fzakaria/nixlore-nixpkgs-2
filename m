From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses: Mark unclear GPL licenses explicitly deprecated
Date: Wed, 23 Dec 2020 07:15:17 +0000
Message-ID: <107417.rc547741650@nixpkgs.nixlore.dev>
In-Reply-To: <107417.patch.9d5bd8b835dd@nixpkgs.nixlore.dev>
References: <107417@nixpkgs.nixlore.dev> <107417.patch.9d5bd8b835dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107417#discussion_r547741650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -817,14 +817,54 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>    };
>  } // {
>    # TODO: remove legacy aliases

I think this todo comment ca be removed.
