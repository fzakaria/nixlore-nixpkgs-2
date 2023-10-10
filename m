From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: detail the format of preferences
Date: Tue, 10 Oct 2023 16:36:13 +0000
Message-ID: <260204.rc1352886188@nixpkgs.nixlore.dev>
In-Reply-To: <260204.patch.130ed284d783@nixpkgs.nixlore.dev>
References: <260204@nixpkgs.nixlore.dev> <260204.patch.130ed284d783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260204#discussion_r1352886188
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -67,8 +67,17 @@ in
> [...]
>  
> +        You should use full strings like [preferences within policies.](https://mozilla.github.io/policy-templates/#preferences)
> +
>          ${organisationInfo}
>        '';
> +      example = literalExpression ''
> +        # should be full strings like preferences within policies
> +        # https://mozilla.github.io/policy-templates/#preferences

This just repeats a line in `description`.  I do not think it is needed.
```suggestion
```
