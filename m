From: "master-hax" <master-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: pam_ssh_agent_auth: Support ed25519-sk
Date: Mon, 12 Aug 2024 07:38:25 +0000
Message-ID: <195942.c2283292463@nixpkgs.nixlore.dev>
In-Reply-To: <195942@nixpkgs.nixlore.dev>
References: <195942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195942#issuecomment-2283292463
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @duament! the weird thing is, there is a build flag [withFIDO](https://github.com/NixOS/nixpkgs/blob/25e9685b9aaf0ea1b3654a1909711399a3b0020f/pkgs/tools/networking/openssh/common.nix#L32) on the openssh package that seems to be enabled by default - i don't understand why it doesn't work
