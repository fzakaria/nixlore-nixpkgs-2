From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 11:53:31 +0000
Message-ID: <141980.c945100180@nixpkgs.nixlore.dev>
In-Reply-To: <141980@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#issuecomment-945100180
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Who will be in charge of rebasing these? I certainly won't be doing that. A regular Systemd upgrade is already very involved for us.

"They should not block future systemd upgrades."

Just like with many other packages this _will_ break regularly on systemd upgrades, but that's fine. You don't have to care about these patches at all. Some musl user (most of which are already very involved with distro development) will submit an update once the rebased patchset is available in OpenEmbedded.
