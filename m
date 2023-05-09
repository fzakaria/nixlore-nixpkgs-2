From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: init at 2.0.785
Date: Tue, 09 May 2023 21:06:07 +0000
Message-ID: <192829.rc1189131927@nixpkgs.nixlore.dev>
In-Reply-To: <192829.patch.366fc5fc4ea7@nixpkgs.nixlore.dev>
References: <192829@nixpkgs.nixlore.dev> <192829.patch.366fc5fc4ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192829#discussion_r1189131927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/git-credential-manager/default.nix b/pkgs/development/tools/misc/git-credential-manager/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "git-credential-manager";
> +  version = "2.0.785";
> +
> +  src = fetchFromGitHub {
> +    owner = "GitCredentialManager";
> +    repo = "git-credential-manager";
> +    rev = "v2.0.785";

```suggestion
    rev = "v${version}";
```
