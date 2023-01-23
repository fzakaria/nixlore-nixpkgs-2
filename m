From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Mon, 23 Jan 2023 22:11:26 +0000
Message-ID: <206598.rc1084623955@nixpkgs.nixlore.dev>
In-Reply-To: <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1084623955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Nike-Inc/gimme-aws-creds";
> +    changelog = "https://github.com/Nike-Inc/gimme-aws-creds/releases";
> +    description = "A CLI that utilizes Okta IdP via SAML to acquire temporary AWS credentials";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ dennajort ];
> +    mainProgram = "gimme-aws-creds";

```suggestion
```
this defaults to pname
