From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecm: init at 0.22.1
Date: Sun, 23 Apr 2023 20:14:55 +0000
Message-ID: <227826.rc1174637309@nixpkgs.nixlore.dev>
In-Reply-To: <227826.patch.5fd3e4bfe9b2@nixpkgs.nixlore.dev>
References: <227826@nixpkgs.nixlore.dev> <227826.patch.5fd3e4bfe9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227826#discussion_r1174637309
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecm/default.nix b/pkgs/applications/networking/cluster/kubecm/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "kubecm";
> +  version = "0.22.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sunny0826";
> +    repo = pname;

```suggestion
    repo = "kubecm";
```
