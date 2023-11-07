From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 07 Nov 2023 02:03:54 +0000
Message-ID: <252057.rc1384259749@nixpkgs.nixlore.dev>
In-Reply-To: <252057.patch.a737426033d5@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev> <252057.patch.a737426033d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#discussion_r1384259749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/channel-pin.yml b/.github/workflows/channel-pin.yml
> @@ -0,0 +1,118 @@
> +name: Update channel pins
> +
> +on:
> +  push:
> +    branches:
> +      - nixos-unstable
> +      # Any release branches like nixos-23.05
> +      - 'nixos-[0-9][0-9].[0-9][0-9]'

```suggestion
      # Any release branches like nixos-23.05
      - 'nixos-[0-9][0-9].[0-9][0-9]'
      # There is code below that assumes any branch not named `nixos-unstable`
      # matches the pattern above; be sure to update that code if you add to this list.
```
