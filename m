From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Sun, 05 Dec 2021 04:45:54 +0000
Message-ID: <147107.rc762509977@nixpkgs.nixlore.dev>
In-Reply-To: <147107.patch.07a8e697f680@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.patch.07a8e697f680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r762509977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchFromGitLab
> +, flutter
> +, olm
> +}:
> +
> +flutter.mkFlutterApp rec {
> +  pname = "fluffychat";
> +  # 42.3 is latest

```suggestion
  # 0.42.3 is latest
```
and the latest is already 1.0.1 https://gitlab.com/famedly/fluffychat/-/tags
