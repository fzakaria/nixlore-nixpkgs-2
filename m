From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Sun, 11 Jun 2023 23:23:13 +0000
Message-ID: <236761.rc1225952547@nixpkgs.nixlore.dev>
In-Reply-To: <236761.patch.fc4f4ab96721@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.patch.fc4f4ab96721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1225952547
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,28 @@
> +{ python3, lib, fetchFromGitea }:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonApplication {
```
