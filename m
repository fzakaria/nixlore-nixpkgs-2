From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add programs.ssh.knownHostsFiles option
Date: Mon, 22 Nov 2021 13:47:16 +0000
Message-ID: <146939.c975541354@nixpkgs.nixlore.dev>
In-Reply-To: <146939@nixpkgs.nixlore.dev>
References: <146939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146939#issuecomment-975541354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /etc/ssh/ssh_known_hosts2 is another OpenSSH default that seems a bit
> weird, but there's no real reason to change that so we'll leave it.

that file is a legacy artifact from when openssh protocol V2 https://salsa.debian.org/ssh-team/openssh/-/blob/master/pathnames.h#L30

No one should be using those IMO.
