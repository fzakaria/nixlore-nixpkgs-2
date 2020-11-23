From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: init at 0.4.6
Date: Mon, 23 Nov 2020 21:23:58 +0000
Message-ID: <102276.rc529005465@nixpkgs.nixlore.dev>
In-Reply-To: <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
References: <102276@nixpkgs.nixlore.dev> <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102276#discussion_r529005465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "secure terminal-session sharing";
> +    homepage = "https://upterm.dev";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.gilligan ];

```suggestion
    maintainers = with maintainers; [ gilligan ];
```
