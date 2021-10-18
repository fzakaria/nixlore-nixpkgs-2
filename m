From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 14:26:01 +0000
Message-ID: <141991.c945829395@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945829395
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>For NixOS, I believe, defining which Capabilities nix-daemon requires, which Socket Families it uses, what kind of Namespace functions it utilizes will carry us to next step.

Next step towards what? What is the threat model? Nix bugs with direct consequences? Insufficient builder sandboxing that you propose to improve? Something else?

Note that service-level restrictions are also restricting all the builds Nix can ever run.
