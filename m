From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chaos: init at 0.1.9
Date: Sat, 29 May 2021 01:21:25 +0000
Message-ID: <124306.rc641870180@nixpkgs.nixlore.dev>
In-Reply-To: <124306.patch.2ac1c370da07@nixpkgs.nixlore.dev>
References: <124306@nixpkgs.nixlore.dev> <124306.patch.2ac1c370da07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124306#discussion_r641870180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chaos/default.nix b/pkgs/tools/networking/chaos/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "chaos";
> +  version = "0.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "projectdiscovery";
> +    repo = pname;

```suggestion
    repo = "chaos-client";
```
