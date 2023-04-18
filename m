From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Tue, 18 Apr 2023 04:47:59 +0000
Message-ID: <199379.rc1169483976@nixpkgs.nixlore.dev>
In-Reply-To: <199379.rc1169211471@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.rc1169211471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169483976
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, mkDerivation

Should mkDerivation not be used alone when using libsForQt5.callPackage? This is what I saw from other Qt packages, but I couldn't find information in the manual.
