From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Thu, 21 Sep 2023 19:19:26 +0000
Message-ID: <256491.c1730161824@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#issuecomment-1730161824
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this sudo-rs module contains both sudo and sudo-rs support, would it make sense to name it sudo-experimental or sudo-exp for short and use that as a sort of testing ground for sudo-related changes? This might also prove useful in the future, for example to try alternatives to SETENV (which is arround to allow user-profile binaries to be ran via sudo)
