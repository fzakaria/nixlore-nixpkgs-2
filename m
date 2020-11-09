From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devour: init at 12
Date: Mon, 09 Nov 2020 20:56:03 +0000
Message-ID: <103227.rc520114554@nixpkgs.nixlore.dev>
In-Reply-To: <103227.patch.8e995109f28c@nixpkgs.nixlore.dev>
References: <103227@nixpkgs.nixlore.dev> <103227.patch.8e995109f28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103227#discussion_r520114554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/devour/default.nix b/pkgs/tools/X11/devour/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  '';
> +
> +  buildInputs = [ libX11 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Devour hides your current window before launching an external program and unhides it after quitting.";
> +    homepage = "https://github.com/salman-abedin/devour";
> +    maintainers = [ maintainers.mazurel ];

```suggestion
    maintainers = with maintainers; [ mazurel ];
```
