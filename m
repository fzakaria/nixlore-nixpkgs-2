From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.5.0 -> 2.6.1
Date: Tue, 14 Feb 2023 17:21:41 +0000
Message-ID: <213990.rc1106128400@nixpkgs.nixlore.dev>
In-Reply-To: <213990.patch.2c102088fad9@nixpkgs.nixlore.dev>
References: <213990@nixpkgs.nixlore.dev> <213990.patch.2c102088fad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213990#discussion_r1106128400
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -75,7 +72,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.com/cryptsetup/cryptsetup/";

```suggestion
    homepage = "https://gitlab.com/cryptsetup/cryptsetup/";
    changelog = "https://gitlab.com/cryptsetup/cryptsetup/-/raw/v${version}/docs/v${version}-ReleaseNotes";
```
