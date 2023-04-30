From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshocker: init at 0.3.2
Date: Sun, 30 Apr 2023 17:43:26 +0000
Message-ID: <229104.rc1181268418@nixpkgs.nixlore.dev>
In-Reply-To: <229104.patch.79e27b69757d@nixpkgs.nixlore.dev>
References: <229104@nixpkgs.nixlore.dev> <229104.patch.79e27b69757d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229104#discussion_r1181268418
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshocker/default.nix b/pkgs/tools/security/sshocker/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-WcPKMF8KNx7zlsdTnFf8vnW/uZZL1F4JWqMK7+qmyCk=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/lima-vm/sshocker/pkg/version.Version=${version}"

```suggestion
    "-X=github.com/lima-vm/sshocker/pkg/version.Version=${version}"
```
