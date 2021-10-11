From: "markpash" <markpash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 19:59:10 +0000
Message-ID: <141284.c940400602@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940400602
X-GitHub-Login: markpash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTF should be kept IMO, but there's probably some other configs that we've forgotten to set which could reduce the size, maybe we could test them out before disabling BTF? Keeping BTF by default is the way to go, it's not a "debug only" feature.
