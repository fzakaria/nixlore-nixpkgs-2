From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Mon, 10 Jan 2022 15:16:08 +0000
Message-ID: <153091.c1008974629@nixpkgs.nixlore.dev>
In-Reply-To: <153091@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#issuecomment-1008974629
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got Reverse Prime working now.  It should work for both AMD and Intel systems but I cannot test the Intel side of things.  Although, it's kinda buggy because it's a new feature so ymmv (AMD support is particularly new). https://forums.developer.nvidia.com/t/the-all-new-outputsink-feature-aka-reverse-prime/129828/  But at least as it becomes more stable, NixOS shouldn't have to change anything to benefit except updating the proprietary NVIDIA driver.

Should I create a separate PR for Reverse Prime support or just add that to this one?
