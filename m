From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu: Illegal instruction (core dumped)
Date: Thu, 11 Aug 2022 10:21:00 +0000
Message-ID: <185644.c1211799937@nixpkgs.nixlore.dev>
In-Reply-To: <185644@nixpkgs.nixlore.dev>
References: <185644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185644#issuecomment-1211799937
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a case of https://github.com/NixOS/nixpkgs/issues/185665 where `zig` uses `-march=native` and hydra builds binaries with too high CPU requirement.
