From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20210518.0 -> 20220905.0
Date: Sun, 04 Sep 2022 18:56:40 +0000
Message-ID: <189698.rc962355136@nixpkgs.nixlore.dev>
In-Reply-To: <189698.patch.f548decfff50@nixpkgs.nixlore.dev>
References: <189698@nixpkgs.nixlore.dev> <189698.patch.f548decfff50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189698#discussion_r962355136
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -1,127 +1,45 @@
> [...]
>  , fetchFromGitHub
> -, callPackage
> -, bash
> -, cacert
> -, git
> -, glibcLocales
> -, go
> +, unstableGitUpdater

Doesn't look like this is being used
