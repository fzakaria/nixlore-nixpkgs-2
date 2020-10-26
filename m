From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: allow specifying a protocol for a remote-builder when using `pkgs.nixUnstable`
Date: Mon, 26 Oct 2020 12:36:39 +0000
Message-ID: <100756.c716518529@nixpkgs.nixlore.dev>
In-Reply-To: <100756@nixpkgs.nixlore.dev>
References: <100756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100756#issuecomment-716518529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra could you give me an example for that? I'm not sure if that's really a better idea though as this would conflict with things like `sshUser` as well (which means that if you need to specify an alternative protocol for a machine, you'd have to change the full URL).
