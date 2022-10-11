From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Tue, 11 Oct 2022 21:24:35 +0000
Message-ID: <194578.c1275291086@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1275291086
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I do it within this PR (in an additional commit) as the plugin will be removed with the upgrade to OBS28 or should it be another depending PR (like `librist` and `libajantv2`)

Do it in this PR; if you do it in a new PR master becomes broken (no obs-websocket but also no OBS 28).
