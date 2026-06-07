From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add postTransform
Date: Sun, 07 Jun 2026 22:12:03 +0000
Message-ID: <163601.c4644255242@nixpkgs.nixlore.dev>
In-Reply-To: <163601@nixpkgs.nixlore.dev>
References: <163601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163601#issuecomment-4644255242
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not support type-merging, as functions do not compose commutatively.

Would need some sort of automatic unwrapping and rewrapping for @MattSturgeon's use case, #528474. That way we could support wrappers in *both/all* decls using the existing logic, and in *one* out of multiple by means of the new rewrapping.
@hsjobeki do you think this is feasible?
@MattSturgeon does that sound like this could perhaps be a sufficient solution for your use case?
