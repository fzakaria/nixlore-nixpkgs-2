From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-capacity: init at 0.5.1
Date: Mon, 18 Jan 2021 14:40:36 +0000
Message-ID: <99344.rc559612059@nixpkgs.nixlore.dev>
In-Reply-To: <99344.patch.d769ea7f8636@nixpkgs.nixlore.dev>
References: <99344@nixpkgs.nixlore.dev> <99344.patch.d769ea7f8636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99344#discussion_r559612059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube-capacity/default.nix b/pkgs/applications/networking/cluster/kube-capacity/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "kube-capacity";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "robscott";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
