From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-example: init at 1.0.1
Date: Mon, 18 Jan 2021 14:41:29 +0000
Message-ID: <99348.rc559612636@nixpkgs.nixlore.dev>
In-Reply-To: <99348.patch.1c1aa069272c@nixpkgs.nixlore.dev>
References: <99348@nixpkgs.nixlore.dev> <99348.patch.1c1aa069272c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99348#discussion_r559612636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-example/default.nix b/pkgs/applications/networking/cluster/kubectl-example/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule rec {
> +  pname = "kubectl-example";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "seredot";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
