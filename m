From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 24 Aug 2023 09:45:35 +0000
Message-ID: <237439.rc1304079264@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1303816363@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1303816363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1304079264
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/check-references/Cargo.toml b/pkgs/test/by-name/check-references/Cargo.toml
> @@ -0,0 +1,8 @@
> +[package]
> +name = "check-references"

Should not be a problem anymore in the [updated tooling PR](https://github.com/NixOS/nixpkgs/pull/250885).
