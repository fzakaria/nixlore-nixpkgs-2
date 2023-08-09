From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: update to latest upstream/master
Date: Wed, 09 Aug 2023 22:35:03 +0000
Message-ID: <248204.c1672267195@nixpkgs.nixlore.dev>
In-Reply-To: <248204@nixpkgs.nixlore.dev>
References: <248204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248204#issuecomment-1672267195
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool, unfortunately I think you'll agree that updating a user from a release branch to an alpha branch would be unexpected.

I guess they're more focused on llama-cpp since the last official release was months ago and they're usually so quick.

I see a few approaches:
1. Wait for a proper release
2. Create a flake and PR it to whisper's repo (best option I think)
3. Create an alternate `openai-whisper-cpp-unstable` package, ideally as a variation of the existing one, no need to duplicate files.

Would you consider the flake option? For llama-cpp [a recent discussion](https://github.com/NixOS/nixpkgs/pull/225058#issuecomment-1641741957) ended up deciding something similar.
