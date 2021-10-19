From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Tue, 19 Oct 2021 20:19:15 +0000
Message-ID: <100057.c947073898@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-947073898
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please open a terminal under graphical session and check if you have `__NIXOS_SET_ENVIRONMENT_DONE` set. If not, please ensure your shell is enabled by `programs.<shell_name>.enable`.

That might not be enough to check... the terminal may be using a login shell.

I think snooping around /proc/ and the PID of some components of the graphical session may be necessary to validate.
