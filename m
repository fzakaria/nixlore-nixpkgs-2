From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.8 -> 0.9.17
Date: Fri, 18 Aug 2023 13:28:02 +0000
Message-ID: <249787.rc1298453209@nixpkgs.nixlore.dev>
In-Reply-To: <249787.rc1297650734@nixpkgs.nixlore.dev>
References: <249787@nixpkgs.nixlore.dev> <249787.rc1297650734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249787#discussion_r1298453209
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitless/default.nix b/pkgs/applications/version-management/gitless/default.nix
> @@ -21,6 +21,7 @@ python3.pkgs.buildPythonApplication rec {
>      sh
>      pygit2
>      clint

Confirmed, still builds and runs with both of those removed, thanks!
