From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 13:41:58 +0000
Message-ID: <239916.rc1242213613@nixpkgs.nixlore.dev>
In-Reply-To: <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242213613
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/transfer-sh/default.nix b/pkgs/servers/transfer-sh/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "dutchcoders";
> +    repo = "transfer.sh";
> +    hash = "sha256-87BqRJjjyXHejYbmJiG6nEPmThT1h1jW3XWq3FlzE5I=";
> +  };
> +
> +  vendorSha256 = "sha256-CpEdWhvvQhvTWra7xQnXgJWKDnaod6NHkGiz4hoTy4g=";

```suggestion
  vendorHash = "sha256-CpEdWhvvQhvTWra7xQnXgJWKDnaod6NHkGiz4hoTy4g=";
```
