From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: init at 0.32.0
Date: Mon, 23 Aug 2021 08:00:26 +0000
Message-ID: <135395.rc693747492@nixpkgs.nixlore.dev>
In-Reply-To: <135395.patch.ab4f3c81c80b@nixpkgs.nixlore.dev>
References: <135395@nixpkgs.nixlore.dev> <135395.patch.ab4f3c81c80b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135395#discussion_r693747492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/vouch/vouch-proxy";
> +    description = "An SSO and OAuth / OIDC login solution for NGINX using the auth_request module";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ em0lar ];
> +    platforms = platforms.all;

```suggestion
```
set by buildGoModule to a subset.
