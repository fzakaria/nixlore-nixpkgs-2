From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@mockoon/cli: init at 4.1.0
Date: Sun, 30 Nov 2025 06:40:53 +0000
Message-ID: <252081.c3592279893@nixpkgs.nixlore.dev>
In-Reply-To: <252081@nixpkgs.nixlore.dev>
References: <252081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252081#issuecomment-3592279893
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to make this a draft. Here's some information on how to [create a package with buildNpmPackage](https://nixos.org/manual/nixpkgs/unstable/#javascript-buildNpmPackage).

Using buildNpmPackage will avoid merge conflicts and will also allow you to [merge automated updates](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#tools-for-maintainers) without waiting for a committer.
