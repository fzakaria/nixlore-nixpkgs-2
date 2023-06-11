From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-manager: init at 2.1.2
Date: Sun, 11 Jun 2023 23:38:22 +0000
Message-ID: <236850.rc1225958338@nixpkgs.nixlore.dev>
In-Reply-To: <236850.patch.fe8e9b8926f1@nixpkgs.nixlore.dev>
References: <236850@nixpkgs.nixlore.dev> <236850.patch.fe8e9b8926f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236850#discussion_r1225958338
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "git-credential-manager";
> +  version = "2.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "git-ecosystem";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-PeQ9atSCgSvduAcqY2CnNJH3ucvoInduA5i8dPUJiHo=";

```suggestion
    hash = "sha256-PeQ9atSCgSvduAcqY2CnNJH3ucvoInduA5i8dPUJiHo=";
```
