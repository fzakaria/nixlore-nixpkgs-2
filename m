From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Mon, 19 Jul 2021 18:47:14 +0000
Message-ID: <130334.rc672545171@nixpkgs.nixlore.dev>
In-Reply-To: <130334.r709863124@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.r709863124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r672545171
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/coreterminal/libcprime/default.nix b/pkgs/applications/terminal-emulators/coreterminal/libcprime/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv
> +, lib
> +, fetchzip
> +, libnotify
> +, cmake
> +, ninja
> +, full
> +}:

```suggestion
{ mkDerivation
, lib
, fetchFromGitLab
, libnotify
, cmake
, ninja
, qtbase
, qtconnectivity
}:
```
