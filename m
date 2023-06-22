From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:38:55 +0000
Message-ID: <238857.rc1238545422@nixpkgs.nixlore.dev>
In-Reply-To: <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238545422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
>    meta = with lib; {
> -    description = "Pritunl OpenVPN client CLI";
> -    homepage = "https://github.com/pritunl/pritunl-client-electron/tree/master/cli";
> +    description = "Pritunl OpenVPN client";
> +    homepage = "https://client.pritunl.com/";
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ minizilla ];
> +    maintainers = with maintainers; [minizilla andrevmatos];

```suggestion
    maintainers = with maintainers; [ minizilla andrevmatos ];
```
