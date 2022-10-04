From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 10:43:19 +0000
Message-ID: <194345.c1266754424@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1266754424
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent a while trying to hack Nix to operate in a read-only mode where it wouldn't try to do things like `chmod` directories, but it was kind of a mess.

I tried that too at one point and got pretty much the same results.

It is pretty weird how insistent Nix is about being able to write to `/nix/store`.
