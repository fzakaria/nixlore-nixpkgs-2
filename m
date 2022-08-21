From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Various Python package fixes after the migration to unittestCheckHook
Date: Sun, 21 Aug 2022 22:11:58 +0000
Message-ID: <187778.c1221629926@nixpkgs.nixlore.dev>
In-Reply-To: <187778@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778#issuecomment-1221629926
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Do you mind taking a look at `cymem`? They use pytest in CI (which is why I switched to it, let me know if I should revert) but unittest and pytest both throw that same error, when that doesn't happen in their CI. Thanks.
