From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 11:59:40 +0000
Message-ID: <180598.rc916748846@nixpkgs.nixlore.dev>
In-Reply-To: <180598.patch.85f088766267@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.patch.85f088766267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916748846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +      };
> +
> +      host = mkOption {
> +        type = types.str;
> +        default = "[::1]";
> +        example = "mail.example.org";
> +        description = ''
> +          The imaps server's address.

```suggestion
          The IMAP server address
```
