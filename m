From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] damon: init at unstable-2021-10-12
Date: Tue, 12 Oct 2021 18:06:18 +0000
Message-ID: <141384.rc727376694@nixpkgs.nixlore.dev>
In-Reply-To: <141384.patch.1a5a55a7fa84@nixpkgs.nixlore.dev>
References: <141384@nixpkgs.nixlore.dev> <141384.patch.1a5a55a7fa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141384#discussion_r727376694
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/damon/default.nix b/pkgs/tools/admin/damon/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  vendorSha256 = "sha256-/ZZxw6qEUJQUz3J0TxUYJECCcX276r74g0N2tV77+8I=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hashicorp/damon";
> +    license = licenses.mpl20;
> +    description = "A terminal UI (TUI) for HashiCorp Nomad";
> +    maintainers = teams.iog;

```suggestion
    maintainers = teams.iog.members;
    mainProgram = "damon";
```
