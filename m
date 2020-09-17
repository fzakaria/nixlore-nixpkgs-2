From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Thu, 17 Sep 2020 11:31:46 +0000
Message-ID: <98100.c694171333@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-694171333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I just deployed the host key to `/run/keys` on the target machine and now the activation scripts work. That feels less than ideal because I now have to upload secrets before I can properly deploy the machine, which is especially weird for new machines.
