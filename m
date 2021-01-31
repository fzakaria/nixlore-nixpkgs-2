From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.11.0
Date: Sun, 31 Jan 2021 19:21:03 +0000
Message-ID: <107557.c770435330@nixpkgs.nixlore.dev>
In-Reply-To: <107557@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557#issuecomment-770435330
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have seen this issue with cargo-vendor before but also don't have a solution for it.

`cargo update --aggressive` before `cargo vendor` might help

from https://github.com/timberio/vector/issues/5738#issuecomment-766714994, which is one of the upstream issues triggered by our problem
