From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-explore: init at 0.7.1
Date: Sun, 30 Jul 2023 18:41:54 +0000
Message-ID: <246227.rc1278602609@nixpkgs.nixlore.dev>
In-Reply-To: <246227.patch.946f7868f042@nixpkgs.nixlore.dev>
References: <246227@nixpkgs.nixlore.dev> <246227.patch.946f7868f042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246227#discussion_r1278602609
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-explore/default.nix b/pkgs/applications/networking/cluster/kubectl-explore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "keisku";
> +    repo = "kubectl-explore";
> +    rev = "v${version}";
> +    hash = "sha256-4WxvVsA05Mta7AcrGe26B+Up+x/gwdlCnb/PN9Ehu18=";
> +  };
> +
> +  vendorSha256 = "sha256-z/bPfY9UVqOnrA9jNUtM7jg53/URAMAJQAqH9D5KVPQ=";

```suggestion
  vendorHash = "sha256-z/bPfY9UVqOnrA9jNUtM7jg53/URAMAJQAqH9D5KVPQ=";
```
