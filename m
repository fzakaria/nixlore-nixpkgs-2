From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Mon, 01 May 2023 06:35:38 +0000
Message-ID: <229201.rc1181418119@nixpkgs.nixlore.dev>
In-Reply-To: <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1181418119
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

cc @Ma27 (as original author):
Why is this `yarn.nix` even needed?
`mkYarnModules` is able to create it ad-hoc.
See https://github.com/NixOS/nixpkgs/blob/8267f0fae727f0af71fa618a0fcf19ec0a9a4d4e/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L69 
and https://github.com/NixOS/nixpkgs/blob/8267f0fae727f0af71fa618a0fcf19ec0a9a4d4e/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L420-L422
