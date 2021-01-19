From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: init at 0.0.2
Date: Tue, 19 Jan 2021 23:31:24 +0000
Message-ID: <107618.rc560571267@nixpkgs.nixlore.dev>
In-Reply-To: <107618.patch.44f39b8420bf@nixpkgs.nixlore.dev>
References: <107618@nixpkgs.nixlore.dev> <107618.patch.44f39b8420bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107618#discussion_r560571267
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitjacker/default.nix b/pkgs/tools/security/gitjacker/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  preCheck = ''
> +    export PATH=$TMPDIR/usr/bin:$PATH
> +  '';
> +
> +  meta = with lib; {
> +    description = "Leak git repositories from misconfigured websites";
> +    longDecsription = ''

```suggestion
    longDescription = ''
```
