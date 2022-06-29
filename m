From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: systemd service hardening
Date: Wed, 29 Jun 2022 15:08:41 +0000
Message-ID: <163030.c1170100827@nixpkgs.nixlore.dev>
In-Reply-To: <163030@nixpkgs.nixlore.dev>
References: <163030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163030#issuecomment-1170100827
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I use this on several projects without docker; but nothing that uses the make build system.

Is this an open source project, or do you have an open source minimal reproduction?  Happy to help debug and change the defaults for the service accordingly.  There should be a less-permissive `SystemCallFilter` value that still works.
