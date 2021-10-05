From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 08:30:26 +0000
Message-ID: <140532.rc722009912@nixpkgs.nixlore.dev>
In-Reply-To: <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev> <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r722009912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
> @@ -0,0 +1,56 @@
> +{ lib,
> +  fetchFromGitHub,
> +  python3

```suggestion
{ lib
, fetchFromGitHub
, python3
```
