From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-cursors: init at unstable-2022-06-17
Date: Tue, 29 Mar 2022 23:35:31 +0000
Message-ID: <166264.rc837992037@nixpkgs.nixlore.dev>
In-Reply-To: <166264.patch.3e5788b456e9@nixpkgs.nixlore.dev>
References: <166264@nixpkgs.nixlore.dev> <166264.patch.3e5788b456e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166264#discussion_r837992037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
> @@ -0,0 +1,26 @@
> +{ fetchFromGitHub, lib, stdenvNoCC }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "WhiteSur-cursors";

```suggestion
  pname = "whitesur-cursors";
```
