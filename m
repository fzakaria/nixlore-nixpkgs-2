From: "markpash" <markpash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 20:14:01 +0000
Message-ID: <141284.c940409840@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940409840
X-GitHub-Login: markpash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it's worth using this PR as an opportunity to figure this out rather than blanket disabling again and breaking applications and workflows. Does every module balloon in size or just ZFS?

What happens if we disable `CONFIG_DEBUG_INFO_BTF_MODULES`?
