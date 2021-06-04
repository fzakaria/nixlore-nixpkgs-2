From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevirt: init at 0.41.0
Date: Fri, 04 Jun 2021 07:10:50 +0000
Message-ID: <125561.rc645342043@nixpkgs.nixlore.dev>
In-Reply-To: <125561.patch.ef21d2e26ba2@nixpkgs.nixlore.dev>
References: <125561@nixpkgs.nixlore.dev> <125561.patch.ef21d2e26ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125561#discussion_r645342043
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubevirt/default.nix b/pkgs/development/tools/kubevirt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "kubevirt";
> +  version = "0.41.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubevirt";
> +    repo = "kubevirt";

Opinionated change:

```suggestion
    owner = pname;
    repo = pname;
```
