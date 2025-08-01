From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 00:20:23 +0000
Message-ID: <213320.rc2246616240@nixpkgs.nixlore.dev>
In-Reply-To: <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2246616240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -43,6 +44,9 @@ stdenv.mkDerivation rec {
>    # default setup.
>    nixosModuleDeps = [
>      "cloud_notify"
> +    "cloud_notify_encrypted"

This is only for the nixos module and will be reduced a lot with the 13.0.0 update
