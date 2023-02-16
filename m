From: "khaledhosny" <khaledhosny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] harfbuzz: add patch for CVE-2023-25193
Date: Thu, 16 Feb 2023 16:39:55 +0000
Message-ID: <216513.c1433378832@nixpkgs.nixlore.dev>
In-Reply-To: <216513@nixpkgs.nixlore.dev>
References: <216513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216513#issuecomment-1433378832
X-GitHub-Login: khaledhosny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch breaks fonts and was reversed upstream, see the discussion in the upstream commit: https://github.com/harfbuzz/harfbuzz/commit/85be877925ddbf34f74a1229f3ca1716bb6170dc (it was reverted in https://github.com/harfbuzz/harfbuzz/commit/661050b4659ee490dfe622821bc7fde7d1c40510, with the fix that ended up in the release being https://github.com/harfbuzz/harfbuzz/commit/8708b9e081192786c027bb7f5f23d76dbe5c19e8).
