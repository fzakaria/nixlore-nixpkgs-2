From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Tue, 09 Nov 2021 19:39:58 +0000
Message-ID: <144772.c964474915@nixpkgs.nixlore.dev>
In-Reply-To: <144772@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#issuecomment-964474915
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildUseFHSUserEnv is used because [`nix-environment`](https://github.com/nix-community/nix-environments/blob/master/envs/arduino/shell.nix) and [`platformio`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/embedded/platformio/chrootenv.nix) do it the same way.
