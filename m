From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: add meta.mainProgram
Date: Mon, 11 Sep 2023 22:27:24 +0000
Message-ID: <254626.rc1322130253@nixpkgs.nixlore.dev>
In-Reply-To: <254626.patch.f3330306db13@nixpkgs.nixlore.dev>
References: <254626@nixpkgs.nixlore.dev> <254626.patch.f3330306db13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254626#discussion_r1322130253
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -38,13 +37,14 @@ python3.pkgs.buildPythonApplication rec {
>    meta = with lib; {
>      changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${version}";

Also this should be after the descriptions and the homepage.
