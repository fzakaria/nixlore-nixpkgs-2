From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.cc-by-nd-30: Specify redistributable = true
Date: Fri, 13 Jan 2023 10:43:34 +0000
Message-ID: <203109.rc1069231640@nixpkgs.nixlore.dev>
In-Reply-To: <203109.patch.52c16fff7e1b@nixpkgs.nixlore.dev>
References: <203109@nixpkgs.nixlore.dev> <203109.patch.52c16fff7e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203109#discussion_r1069231640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -250,6 +250,13 @@ in mkLicense lset) ({
>      spdxId = "CC-BY-ND-3.0";
>      fullName = "Creative Commons Attribution-No Derivative Works v3.00";
>      free = false;
> +
> +    # This license permits redistribution of the unmodified work.
> +    # As CC licenses, except CC0, is not suitable for software licensing
> +    # and is mainly used to license data such as fonts and themes,
> +    # they usually won't be patched or linked,

We cannot guarantee this and it is safer to keep the license like it is.
