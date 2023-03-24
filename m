From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 24 Mar 2023 07:01:52 +0000
Message-ID: <176828.c1482344026@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#issuecomment-1482344026
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm the `luks` test is hanging on aarch64. But it seems like that's true on `nixos-unstable-small` as well, so it's unlikely to have anything to do with this PR. So I'll go ahead and merge, given that everything else passed and it looks good to me.
