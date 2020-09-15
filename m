From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira: 2020-05-01 -> 0.0.13
Date: Tue, 15 Sep 2020 00:48:53 +0000
Message-ID: <98007.c692394143@nixpkgs.nixlore.dev>
In-Reply-To: <98007@nixpkgs.nixlore.dev>
References: <98007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98007#issuecomment-692394143
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kept unstable because it's still early alpha software, all they did is recently start tagging builds. Does -unstable on nixos just mean an untagged / dated release? If so it should probably be removed, contributing.md doesn't say anything about this but I thought I remember reading somewhere in nix docs what -unstable means

`*-unstable` **packages** exists for packages that simultaneously distribute an unstable version with a stable version, or are just strictly alpha software. I can see from the version `0.0.13` (if this is actual semantic version) as a pre-release. So I guess we **don't** have to change this just yet.
