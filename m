From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.paperwork-backend: Fix tests
Date: Sun, 21 Aug 2022 18:45:11 +0000
Message-ID: <187707.r1079705717@nixpkgs.nixlore.dev>
In-Reply-To: <187707@nixpkgs.nixlore.dev>
References: <187707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187707#pullrequestreview-1079705717
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

<s>paperwork-backend is not supposed to depend on gtk.</s> it already did, weird

Besides, what is fixed exactly? paperwork and python310Packages.paperwork-backend build successfully for me on x86_64-linux and current master 11a3690d6f9d68964f57708b7a65f2efdae35d47 even without this fix
