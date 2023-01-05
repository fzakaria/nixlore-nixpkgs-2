From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 23:15:23 +0000
Message-ID: <209063.rc1062973843@nixpkgs.nixlore.dev>
In-Reply-To: <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062973843
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

@Ericson2314 should weigh in on this PR.
