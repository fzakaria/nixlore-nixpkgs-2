From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sun, 24 Jan 2021 06:35:03 +0000
Message-ID: <110620.rc563245739@nixpkgs.nixlore.dev>
In-Reply-To: <110620.rc563189198@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.rc563189198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563245739
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hindsight/default.nix b/pkgs/development/tools/hindsight/default.nix
> @@ -0,0 +1,66 @@
> +{ pkgs, lib, fetchFromGitHub }:

FYI, there are a couple examples of passing pkgs as inputs in the python language doc you linked: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies
