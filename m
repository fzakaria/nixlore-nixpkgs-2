From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 04:46:55 +0000
Message-ID: <260344.rc1354078552@nixpkgs.nixlore.dev>
In-Reply-To: <260344.r1669900204@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.r1669900204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354078552
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/incus/default.nix b/pkgs/tools/admin/incus/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Daemon based on liblxc offering a REST API to manage containers";
> +    homepage = "https://linuxcontainers.org/incus/introduction/";
> +    changelog = "https://github.com/lxc/incus/releases/tag/incus-${version}";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ imbearchild ];

```suggestion
    maintainers = with lib.maintainers; [ imbearchild ];
    mainProgram = "<the binary you'd want to run on `nix run`>"
```
