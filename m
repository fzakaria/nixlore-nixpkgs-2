From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: pull upstream fix for binutils-2.39
Date: Thu, 25 Aug 2022 10:36:15 +0000
Message-ID: <188261.r1085207476@nixpkgs.nixlore.dev>
In-Reply-To: <188261@nixpkgs.nixlore.dev>
References: <188261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188261#pullrequestreview-1085207476
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

right -- I saw this one pass on alpine as well; thanks!
(note bpftrace won't build with bcc 0.25.0 for other bpf-things maintainers -- and no fix proposed yet for it. I'll try to send them a PR when time allows but best not to upgrade bcc 0.25 yet until then)

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
