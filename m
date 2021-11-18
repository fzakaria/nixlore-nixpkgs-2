From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2020-12-07 -> unstable-2021-10-18
Date: Thu, 18 Nov 2021 23:46:50 +0000
Message-ID: <145395.c973467095@nixpkgs.nixlore.dev>
In-Reply-To: <145395@nixpkgs.nixlore.dev>
References: <145395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145395#issuecomment-973467095
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not notice anything alarming in the [commit log](https://gitlab.freedesktop.org/plymouth/plymouth/-/compare/c4ced2a2d70edea7fbb95274aa1d01d95928df1b...18363cd887dbfe7e82a2f4cc1a49ef9513919142) but I am not very familiar with the init code.

There is a new service that is supposed to run on shutdown but we do not have `/run/initramfs` so it probably will not work.

cc @puckipedia, who tried to make Plymouth work the last time
cc @samueldr, who seems to be familiar with init
