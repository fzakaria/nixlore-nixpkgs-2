From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wait4x: init at 2.13.0
Date: Tue, 17 Oct 2023 17:00:52 +0000
Message-ID: <260978.rc1362481569@nixpkgs.nixlore.dev>
In-Reply-To: <260978.patch.87c3e377e132@nixpkgs.nixlore.dev>
References: <260978@nixpkgs.nixlore.dev> <260978.patch.87c3e377e132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260978#discussion_r1362481569
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wait4x/package.nix b/pkgs/by-name/wa/wait4x/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # Tests make network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Wait4X allows you to wait for a port or a service to enter the requested state";
> +    homepage = "https://github.com/atkrad/wait4x";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jfvillablanca ];

```suggestion
    mainProgram = "wait4x";
    maintainers = with maintainers; [ jfvillablanca ];
```
