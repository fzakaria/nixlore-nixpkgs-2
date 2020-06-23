From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount_docverif: init at 1.0.0
Date: Tue, 23 Jun 2020 23:11:28 +0000
Message-ID: <91297.rc444557415@nixpkgs.nixlore.dev>
In-Reply-To: <91297.patch.f130e5ba206c@nixpkgs.nixlore.dev>
References: <91297@nixpkgs.nixlore.dev> <91297.patch.f130e5ba206c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91297#discussion_r444557415
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7260,6 +7260,16 @@
> [...]
> +    github = "siriobalmelli";
> +    githubId = 23038812;
> +    name = "Sirio Balmelli";
> +    keys = [{
> +      longkeyid = "ed25519/0xF72C4A887F9A24CA";
> +      fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA";
> +    }];
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
