From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 21:19:17 +0000
Message-ID: <125076.c851686784@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851686784
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Job count inside jobset? I haven't mentioned here, but we've had the huge nixpkgs jobset as `staging-next` for a few weeks now. There it seems harder to remove, because we surely want to detect huge aarch64-darwin regressions before they get into master.

Usually, staging-next is done over 2 weeks. So I think its fine, and aarch64-darwin should probably remain there, assuming there's no other issues.

Just during ZHF, I wanted to have 1 week staging-next cycles just so that more stabilization iterations could be had. And if the llvm refactor was pushed back on, then I think this would been much more feasible for the darwin jobsets.
