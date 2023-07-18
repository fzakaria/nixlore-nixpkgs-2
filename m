From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: make mix interpreter path absolute
Date: Tue, 18 Jul 2023 16:29:53 +0000
Message-ID: <244147.c1640554829@nixpkgs.nixlore.dev>
In-Reply-To: <244147@nixpkgs.nixlore.dev>
References: <244147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244147#issuecomment-1640554829
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found the issues from 2019 onward.

I"m not sure how much of this applies to this specific PR, because it will only result in 2 `/nix/store/...` paths in the shebang, which should fit in `BINPRM_BUF_SIZE`.
