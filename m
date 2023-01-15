From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 15 Jan 2023 18:25:20 +0000
Message-ID: <207115.rc1070660866@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d33f53fa638@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d33f53fa638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1070660866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -14,6 +14,7 @@
>  # This is called "staticOnly" because krb5 does not support
>  # builting both static and shared, see below.
>  , staticOnly ? false
> +, enableSystemVerto ? false

```suggestion
, withVerto ? false
```
