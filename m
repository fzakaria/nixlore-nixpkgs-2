From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MACS2: 2.2.7.1 -> 2.2.8
Date: Sun, 11 Jun 2023 23:36:49 +0000
Message-ID: <236858.rc1225958128@nixpkgs.nixlore.dev>
In-Reply-To: <236858.patch.33cfb4a8beb1@nixpkgs.nixlore.dev>
References: <236858@nixpkgs.nixlore.dev> <236858.patch.33cfb4a8beb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236858#discussion_r1225958128
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/MACS2/default.nix b/pkgs/applications/science/biology/MACS2/default.nix
> @@ -2,32 +2,43 @@
>  
>  python3.pkgs.buildPythonPackage rec {
>    pname = "MACS2";

pnames are usually lowercase (SDL being the only exception).
