From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Tue, 05 Jul 2022 01:22:29 +0000
Message-ID: <160978.c1174499002@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#issuecomment-1174499002
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, the versions in generated.nix and overrides.nix already diverged. For example zxh404.vscode-proto3:

Yeah, I'm aware of that - which is why I'd probably start with a smaller PR that only uses this approach for a limited amount of packages. Then we could move the others in batches, or (more realistically?) try to fake `generate.nix` with the current versions and update them separately.

As for overriding vs redefining - I'll look into it. Checking vim plugins is something I forgot to do here :)
