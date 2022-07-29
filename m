From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Fri, 29 Jul 2022 07:23:11 +0000
Message-ID: <182577.c1198961940@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#issuecomment-1198961940
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a test for the disabled case. Now we ensure that there's a coredump created in the current working directory of a crashing service, since this is what the default sysctl config is supposed to do.
