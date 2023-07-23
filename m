From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 23 Jul 2023 08:45:41 +0000
Message-ID: <241497.c1646783512@nixpkgs.nixlore.dev>
In-Reply-To: <241497@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#issuecomment-1646783512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, why was this closed? I ran into this issue today after updating and after finding this PR and locking the nixpkgs to the ref of #243883 (b61919e5e0b4a6ad12eededfee4af703a9182c4e) the issue still happens so I think this is still needed, unless I'm missing something. Either that or remove the restriction of `settings` that you cant have top level non dict entries in there.
