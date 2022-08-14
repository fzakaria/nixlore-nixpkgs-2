From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add SDL and headless
Date: Sun, 14 Aug 2022 05:51:20 +0000
Message-ID: <186441.r1072030982@nixpkgs.nixlore.dev>
In-Reply-To: <186441@nixpkgs.nixlore.dev>
References: <186441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186441#pullrequestreview-1072030982
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The relations between newly added parameters (`enableVulkan`, `enableHeadless` and `forceWayland`) are a bit confusing, could you try to:
- remove uneeded ones, e.g. removing `enableHeadless` and enabling it if possible
- and add `assert` to make sure these arguments are valid?
