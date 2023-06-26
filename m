From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 13:28:02 +0000
Message-ID: <239916.rc1242194613@nixpkgs.nixlore.dev>
In-Reply-To: <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.patch.d0709aa45ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242194613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/transfer-sh/default.nix b/pkgs/servers/transfer-sh/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = "sha256-CpEdWhvvQhvTWra7xQnXgJWKDnaod6NHkGiz4hoTy4g=";
> +
> +  meta = with lib; {
> +    description = "Easy and fast file sharing and pastebin server with access from the command-line";
> +    homepage = "https://github.com/dutchcoders/transfer.sh";
> +    changelog = "https://github.com/dutchcoders/transfer.sh/releases";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

Why exclude darwin?

```suggestion
```
