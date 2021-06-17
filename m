From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross-compilation
Date: Thu, 17 Jun 2021 06:26:55 +0000
Message-ID: <126912.c862964390@nixpkgs.nixlore.dev>
In-Reply-To: <126912@nixpkgs.nixlore.dev>
References: <126912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126912#issuecomment-862964390
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that libvpx_1_8 still doesn't cross-compile, but only firefox depends on it, so I think it's less of a priority.

That's also the reason why I didn't remove the --enable-external-build flag, it doesn't help anyway.
