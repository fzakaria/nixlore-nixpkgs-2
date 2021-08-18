From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Improve platform checkboxes
Date: Wed, 18 Aug 2021 21:01:59 +0000
Message-ID: <133995.rc691600766@nixpkgs.nixlore.dev>
In-Reply-To: <133995.patch.629f88f3af55@nixpkgs.nixlore.dev>
References: <133995@nixpkgs.nixlore.dev> <133995.patch.629f88f3af55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133995#discussion_r691600766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -15,11 +15,12 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
> [...]
> -   - [ ] NixOS
> -   - [ ] macOS
> -   - [ ] other Linux distributions
> +  - [ ] x86_64-linux
> +  - [ ] aarch64-linux
> +  - [ ] x86_64-darwin
> +  - [ ] aarch64-darwin
> +- [ ] For non-Linux: `sandbox = true` in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))

```suggestion
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
```
