From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 23 Jul 2023 10:10:39 +0000
Message-ID: <241497.c1646800590@nixpkgs.nixlore.dev>
In-Reply-To: <241497@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#issuecomment-1646800590
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, why was this closed? I ran into this issue today after updating and after finding this PR and locking the nixpkgs to the ref of #243883 ([b61919e](https://github.com/NixOS/nixpkgs/commit/b61919e5e0b4a6ad12eededfee4af703a9182c4e)) the issue still happens so I think this is still needed, unless I'm missing something. Either that or remove the restriction of `settings` that you cant have top level non dict entries in there.

I was assuming that since @Ma27 has been successfully running the updated version, that this change here was not needed after all and did not try myself yet https://github.com/NixOS/nixpkgs/pull/243883#issuecomment-1638508076

I'll re-open until we figured out what's going on.

@Ma27 can you comment: do you have `WORK_PATH = /var/lib/gitea` in your `/var/lib/gitea/custom/conf/app.ini`?
