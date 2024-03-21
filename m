From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Thu, 21 Mar 2024 07:38:34 +0000
Message-ID: <222637.c2011387412@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2011387412
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This almost is the same setup that I do. Except that I just pass in a nix store path so that the instance doesn't need to have access to GitHub go evaluate the flake

https://github.com/arianvp/nixos-village/blob/411ebd86eed7cbca31ff23b0aa92b02f311b864d/deploy/asg.tf#L50
