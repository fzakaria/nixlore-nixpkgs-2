From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Wed, 15 Dec 2021 01:34:58 +0000
Message-ID: <147107.rc769176456@nixpkgs.nixlore.dev>
In-Reply-To: <147107.rc762509977@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.rc762509977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r769176456
X-GitHub-Login: mkg20001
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

Hrm I should try the latest version then
