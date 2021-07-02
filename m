From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.3 -> 21.1.4
Date: Fri, 02 Jul 2021 09:39:32 +0000
Message-ID: <128873.c872864910@nixpkgs.nixlore.dev>
In-Reply-To: <128873@nixpkgs.nixlore.dev>
References: <128873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128873#issuecomment-872864910
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `tests.sway on aarch64-linux` failed during the `glinfo` test. This is a bit strange but hopefully not reproducible or at least not related to this PR. Unfortunately I lack a good AArch64 setup to reproduce it locally but given that the `x86_64` test succeeded it's hopefully fine.
