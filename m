From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Sun, 18 Apr 2021 17:30:38 +0000
Message-ID: <105319.c822028506@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#issuecomment-822028506
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently stumbling in the dark with PAM, slowly making some sense of some things in https://github.com/NixOS/nixpkgs/issues/119710 , if we can do anything to improve the debugging experience, that would be cool.

As a small note, `pam_unix.so` also takes an `audit` flag which the man page says gives more output than `debug` but I haven't really confirmed that.

I'm currently waiting for a large rebuild, but the `--enable-debug` flag may be of interest; adding a flag to the nix package and a flag in the module to toggle it.
