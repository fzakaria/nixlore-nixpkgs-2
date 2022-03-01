From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pantheon updates 2022-02-28
Date: Tue, 01 Mar 2022 02:39:17 +0000
Message-ID: <162293.rc816405249@nixpkgs.nixlore.dev>
In-Reply-To: <162293.patch.4646e7f59cd6@nixpkgs.nixlore.dev>
References: <162293@nixpkgs.nixlore.dev> <162293.patch.4646e7f59cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162293#discussion_r816405249
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
> @@ -80,7 +70,6 @@ stdenv.mkDerivation rec {
>      libhandy
>      lightdm
>      mutter
> -    wingpanel-with-indicators

The greeter uses the panel as its own process for a while so I removed this from buildInputs but this still needs to stay in PATH.
