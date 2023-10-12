From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A strategy for evolving the `pkgs/by-name` CI checks
Date: Thu, 12 Oct 2023 00:34:16 +0000
Message-ID: <256788.c1758736950@nixpkgs.nixlore.dev>
In-Reply-To: <256788@nixpkgs.nixlore.dev>
References: <256788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1758736950
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternate approach is to add `--version <VERSION>` to the tool. This way there's no need to have a pinned version of the tool, we can always use the latest one, but just run it twice (once with the previous version, once with the new one) to achieve the same effect

I'm adding such a `--version` in https://github.com/NixOS/nixpkgs/pull/256792 now
