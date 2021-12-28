From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Tue, 28 Dec 2021 19:47:01 +0000
Message-ID: <150846.rc776050577@nixpkgs.nixlore.dev>
In-Reply-To: <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r776050577
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -131,22 +140,34 @@ let
> [...]
> -          Name of the user under which maddy will run. If not specified, a
> -          default user will be created.
> +          User account under which maddy runs.
> +
> +          <note><para>
> +          If left as the default value this user will automatically be created
> +          on system activation, otherwise the sysadmin is responsible for
> +          ensuring the user exists before the naddy service starts.

```suggestion
          ensuring the user exists before the maddy service starts.
```
