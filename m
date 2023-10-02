From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Mon, 02 Oct 2023 00:18:25 +0000
Message-ID: <258487.c1742253000@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1742253000
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge now, after some testing I found out that the `rclonefs` is actually needed too.
I'll add a commit tomorrow.
It's mandatory if one wants to mount as non root.
