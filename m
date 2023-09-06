From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Use systemd-growfs for autoResize (Backport of #234877)
Date: Wed, 06 Sep 2023 19:48:41 +0000
Message-ID: <253597.c1708997640@nixpkgs.nixlore.dev>
In-Reply-To: <253597@nixpkgs.nixlore.dev>
References: <253597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253597#issuecomment-1708997640
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this is still a breaking change, in that it removes ext2 from the list, but maybe we don't care because no one's using that?
