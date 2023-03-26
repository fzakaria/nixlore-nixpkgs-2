From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] countryfetch: init at unstable-2022-03-11
Date: Sun, 26 Mar 2023 21:45:10 +0000
Message-ID: <222194.rc1148653213@nixpkgs.nixlore.dev>
In-Reply-To: <222194.patch.5a324c2bad5b@nixpkgs.nixlore.dev>
References: <222194@nixpkgs.nixlore.dev> <222194.patch.5a324c2bad5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222194#discussion_r1148653213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/countryfetch/default.nix b/pkgs/tools/misc/countryfetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "cmd/countryfetch" ];
> +
> +  meta = with lib; {
> +    description = "A CLI tool to fetch information about countries";
> +    homepage = "https://github.com/CondensedMilk7/countryfetch";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ xel ];
> +    platforms = platforms.unix;

```suggestion
```
default to by buildGoModule
