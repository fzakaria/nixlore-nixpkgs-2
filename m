From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh: Fix session management
Date: Mon, 24 May 2021 20:51:07 +0000
Message-ID: <124232.rc638262835@nixpkgs.nixlore.dev>
In-Reply-To: <124232.patch.f9a619ffb6e7@nixpkgs.nixlore.dev>
References: <124232@nixpkgs.nixlore.dev> <124232.patch.f9a619ffb6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124232#discussion_r638262835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -37,8 +38,16 @@ let
>    };
>  
>    executable = writeText "phosh" ''

You can use `writeShellScript`.
