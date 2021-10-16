From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sat, 16 Oct 2021 21:30:16 +0000
Message-ID: <133431.c945010138@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-945010138
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved the latest merge-conflict. Also fixed the elfutils build where the test-suite started to fail causing quite a bunch of new errors.

@vcunat would you mind cancelling all queued builds at https://hydra.nixos.org/eval/1713242 and start a new eval for https://hydra.nixos.org/jobset/nixpkgs/glibc-2.34 ? :)
