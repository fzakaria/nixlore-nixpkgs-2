From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 13:08:03 +0000
Message-ID: <158513.rc2443305296@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.12f069b61061@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.12f069b61061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443305296
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/pwquality-conf-format.nix b/nixos/modules/security/pwquality/pwquality-conf-format.nix
> @@ -0,0 +1,274 @@
> [...]
> +          str
> +          int
> +          bool
> +          (listOf str)
> +        ])
> +      ))
> +      // {
> +        description = "settings option";

It may not be obvious how some of the syntax is mapped, especially the bools or the list, but by the looks of it, the explicit options have good coverage of the format, so this is probably not much of a problem.
