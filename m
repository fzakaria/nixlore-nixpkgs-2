From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses: Mark unclear GPL licenses explicitly deprecated
Date: Wed, 23 Dec 2020 11:09:01 +0000
Message-ID: <107417.rc547905330@nixpkgs.nixlore.dev>
In-Reply-To: <107417.rc547741650@nixpkgs.nixlore.dev>
References: <107417@nixpkgs.nixlore.dev> <107417.rc547741650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107417#discussion_r547905330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -817,14 +817,54 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>    };
>  } // {
>    # TODO: remove legacy aliases

We still want to get rid of these to prevent people from using the unclear licenses for new packages.
