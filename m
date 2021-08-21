From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 21 Aug 2021 08:21:35 +0000
Message-ID: <130380.rc693324346@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.f7103f89272d@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.f7103f89272d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r693324346
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
> @@ -82,10 +85,16 @@ stdenv.mkDerivation rec {
>      "--sysconfdir=/etc"
>      # We use the patched gnome-settings-daemon
>      "-Dubuntu-patched-gsd=true"

This is no longer useful, I will drop this. Maybe also check if `mesonFlags` from other pkgs needs update.
