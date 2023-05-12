From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testkube: init at 1.10.40
Date: Fri, 12 May 2023 11:31:17 +0000
Message-ID: <218462.rc1192249757@nixpkgs.nixlore.dev>
In-Reply-To: <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
References: <218462@nixpkgs.nixlore.dev> <218462.patch.d6deaa9202b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218462#discussion_r1192249757
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/testkube/default.nix b/pkgs/development/tools/testkube/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6U9tbn1hp4OEI5ZNcknXBm64nJtZtC9nuIpsHSl1rQw=";
> +  };
> +
> +  subPackages = [ "cmd/kubectl-testkube/main.go" ];
> +
> +  vendorSha256 = "sha256-DLh4uKT4/YbA0ZjEZXmryyB5BnlL2XD+8JvHy+Su6pM=";

```suggestion
 vendorSha256 = "sha256-iyR9H5T1eRjEx3vUgxUkXK6fgvJfLb7ux7MdIM3vPOY=";
```
