From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reuse: 0.11.1 -> 0.12.1
Date: Thu, 14 Jan 2021 14:35:11 +0000
Message-ID: <109358.rc557438899@nixpkgs.nixlore.dev>
In-Reply-To: <109358.patch.8f81d7554f6b@nixpkgs.nixlore.dev>
References: <109358@nixpkgs.nixlore.dev> <109358.patch.8f81d7554f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109358#discussion_r557438899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/reuse/default.nix b/pkgs/tools/package-management/reuse/default.nix
> @@ -4,13 +4,13 @@ with python3Packages;

Can you remove the with over everything and only apply it where it is needed?
