From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] unifi5: Follow new mitigation guidelines
Date: Sat, 18 Dec 2021 22:59:01 +0000
Message-ID: <151178.r835807955@nixpkgs.nixlore.dev>
In-Reply-To: <151178@nixpkgs.nixlore.dev>
References: <151178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151178#pullrequestreview-835807955
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With these changes, the tests pass for me. 21.05 has `virtualisation.memorySize = 384;` by default instead of 1024.
