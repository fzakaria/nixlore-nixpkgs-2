From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add 8
Date: Sat, 01 Apr 2023 18:32:51 +0000
Message-ID: <216307.rc1155153597@nixpkgs.nixlore.dev>
In-Reply-To: <216307.patch.b32ee446ee9a@nixpkgs.nixlore.dev>
References: <216307@nixpkgs.nixlore.dev> <216307.patch.b32ee446ee9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216307#discussion_r1155153597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18037,7 +18037,8 @@ with pkgs;
>    gradleGen = gradle-packages.gen;
>    gradle_6 = callPackage gradle-packages.gradle_6 { };

As a next step, please try to remove gradle 6
