From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.5 -> 5.9.8
Date: Fri, 13 Nov 2020 12:08:01 +0000
Message-ID: <103575.c726729432@nixpkgs.nixlore.dev>
In-Reply-To: <103575@nixpkgs.nixlore.dev>
References: <103575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103575#issuecomment-726729432
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't rely on hash mismatches. If an update is reverted without reverting the hash, then there will be no error message and the old tarball will be used.
