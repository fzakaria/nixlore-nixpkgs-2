From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libremidi: init at unstable-2023-05-05
Date: Fri, 19 May 2023 06:48:09 +0000
Message-ID: <232578.rc1198606435@nixpkgs.nixlore.dev>
In-Reply-To: <232578.patch.abc55e615af2@nixpkgs.nixlore.dev>
References: <232578@nixpkgs.nixlore.dev> <232578.patch.abc55e615af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232578#discussion_r1198606435
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libremidi/default.nix b/pkgs/development/libraries/libremidi/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "libremidi";
> +  version = "unstable-2023-05-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "jcelerier";
> +    repo = "libremidi";
> +    rev = "cd2e52d59c8ecc97d751619072c4f4271fa82455";
> +    sha256 = "sha256-CydoCprxqDl5FXjtgT+AckaRTqQAlCDwwrnPDK17A6o=";

```suggestion
    hash = "sha256-CydoCprxqDl5FXjtgT+AckaRTqQAlCDwwrnPDK17A6o=";
```
