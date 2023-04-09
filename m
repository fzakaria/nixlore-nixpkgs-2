From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add tensorflow dnn backend support
Date: Sun, 09 Apr 2023 17:18:41 +0000
Message-ID: <224730.r1376937037@nixpkgs.nixlore.dev>
In-Reply-To: <224730@nixpkgs.nixlore.dev>
References: <224730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224730#pullrequestreview-1376937037
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for me. Not sure how I could test this exactly.

Given that TF is marked as insecure and is _really_ fat, I don't think ffmpeg_full should have it. If it's unmarked in the future, we can think about a ffmpeg_fat variant. Though perhaps we could make the regular ffmpeg fatter (allowing commonly used things like nvenc, vaapi, AV1 etc.) such that running ffmpeg_full is less of a necessity. We'll cross that bridge when we get there though.
