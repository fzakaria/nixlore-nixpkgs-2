From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 17:52:37 +0000
Message-ID: <110405.c766998220@nixpkgs.nixlore.dev>
In-Reply-To: <110405@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#issuecomment-766998220
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at that and I still don't understand- include and exclude works per-patch- AFAICT fetchpatch still expects to be fetching a patchfile, not a git directory composed of patches
