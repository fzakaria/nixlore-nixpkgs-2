From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.5.1 -> 7.5.2
Date: Thu, 29 Dec 2022 14:55:32 +0000
Message-ID: <208185.rc1058997433@nixpkgs.nixlore.dev>
In-Reply-To: <208185.patch.27e22f63403d@nixpkgs.nixlore.dev>
References: <208185@nixpkgs.nixlore.dev> <208185.patch.27e22f63403d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208185#discussion_r1058997433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -7,18 +7,19 @@
> [...]
> +  gitRev = "v${version}";
>  
>    src = fetchFromGitHub {
>      owner = "mattermost";
>      repo = "mattermost-server";
> -    rev = "v${version}";
> -    sha256 = "sha256-uaud5yCJTV3/+5eqHvIurxM1EPtetTWeFTjkPKYmFiA=";
> +    rev = gitRev;

```suggestion
    rev = "v${version}";
```
