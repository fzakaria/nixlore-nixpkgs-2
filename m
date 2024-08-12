From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: pam_ssh_agent_auth: Support ed25519-sk
Date: Mon, 12 Aug 2024 07:49:55 +0000
Message-ID: <195942.c2283310535@nixpkgs.nixlore.dev>
In-Reply-To: <195942@nixpkgs.nixlore.dev>
References: <195942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195942#issuecomment-2283310535
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the weird thing is, there is a build flag [withFIDO](https://github.com/NixOS/nixpkgs/blob/25e9685b9aaf0ea1b3654a1909711399a3b0020f/pkgs/tools/networking/openssh/common.nix#L32) on the openssh package that seems to be enabled by default - i don't understand why it doesn't work

`pam_ssh_agent_auth` doesn't link to openssh. Instead, their repo contains some very old openssh source files. So it has nothing to do with the openssh package in nixpkgs.
