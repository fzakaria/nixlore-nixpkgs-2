From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] chore: modernize PR template
Date: Tue, 07 Jul 2020 18:08:07 +0000
Message-ID: <92612.rc451051082@nixpkgs.nixlore.dev>
In-Reply-To: <92612.patch.4cb2da3f9745@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev> <92612.patch.4cb2da3f9745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612#discussion_r451051082
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,16 +20,28 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
> [...]
>  ###### Things done
> 
> -
> +
> +
> +- [ ] Tested sucessful built of final PR `GITHUB_TOKEN=<YOUR_TOKEN> nixpkgs-review pr <pr-number>`.
> +      If suceeded, within the resulting `nix-shell`:
> +   - [ ] Manually tested execution of all binary files (usually in `./result/bin/`)

Those might be actually in the environment, right? How to discover rebuilt packages properly?
