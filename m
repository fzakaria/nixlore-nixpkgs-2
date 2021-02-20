From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cen64: init at unstable-2020-02-20
Date: Sat, 20 Feb 2021 04:58:41 +0000
Message-ID: <113750.rc579596361@nixpkgs.nixlore.dev>
In-Reply-To: <113750.patch.ed08ba414e2a@nixpkgs.nixlore.dev>
References: <113750@nixpkgs.nixlore.dev> <113750.patch.ed08ba414e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113750#discussion_r579596361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/cen64/default.nix b/pkgs/misc/emulators/cen64/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mv cen64 $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Cycle-Accurate Nintendo 64 Emulator";
> +    license = licenses.bsd3;
> +    homepage = "https://www.cen64.com/";
> +    maintainers = [ lib.maintainers._414owen ];

```suggestion
    maintainers = [ maintainers._414owen ];
```
