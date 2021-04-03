From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tellico: 3.3.3 -> 3.4
Date: Sat, 03 Apr 2021 15:40:43 +0000
Message-ID: <118396.rc606678295@nixpkgs.nixlore.dev>
In-Reply-To: <118396.patch.9e66ef701df7@nixpkgs.nixlore.dev>
References: <118396@nixpkgs.nixlore.dev> <118396.patch.9e66ef701df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118396#discussion_r606678295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
> @@ -54,6 +56,8 @@ mkDerivation rec {
>      libcdio

You are sure extra-cmake-modules should be in both buildInputs?
