From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: init at 0.0.2
Date: Thu, 07 Jan 2021 13:33:07 +0000
Message-ID: <107618.rc553328643@nixpkgs.nixlore.dev>
In-Reply-To: <107618.patch.44f39b8420bf@nixpkgs.nixlore.dev>
References: <107618@nixpkgs.nixlore.dev> <107618.patch.44f39b8420bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107618#discussion_r553328643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitjacker/default.nix b/pkgs/tools/security/gitjacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    longDecsription = ''
> +      Gitjacker downloads git repositories and extracts their contents
> +      from sites where the .git directory has been mistakenly uploaded.
> +      It will still manage to recover a significant portion of a repository
> +      even where directory listings are disabled.
> +    '';
> +    homepage = "https://github.com/liamg/gitjacker";
> +    license = with licenses;  [unlicense ];

```suggestion
    license = with licenses;  [ unlicense ];
```
