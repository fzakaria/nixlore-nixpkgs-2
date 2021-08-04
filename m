From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Wed, 04 Aug 2021 15:27:14 +0000
Message-ID: <126141.c892753840@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-892753840
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've used 21.05 and haven't spotted this bug.

It only occurs if you add new packages to your nixos configuration that don't exist in the image. If your initial install is a subset of the image, you're fine.
