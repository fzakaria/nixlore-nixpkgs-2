From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: init at 1.8.4
Date: Thu, 11 Mar 2021 11:45:33 +0000
Message-ID: <115909.rc592293116@nixpkgs.nixlore.dev>
In-Reply-To: <115909.patch.9b4a5f56ddc0@nixpkgs.nixlore.dev>
References: <115909@nixpkgs.nixlore.dev> <115909.patch.9b4a5f56ddc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115909#discussion_r592293116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/async-profiler/default.nix b/pkgs/development/tools/async-profiler/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A low overhead sampling profiler for Java that does not suffer from Safepoint bias problem";
> +    homepage    = "https://github.com/jvm-profiling-tools/async-profiler";
> +    license     = licenses.asl20;
> +    maintainers = with maintainers; [ mschuwalow ];
> +    platforms   = with platforms; all;

```suggestion
    platforms   = platforms.all;
```
