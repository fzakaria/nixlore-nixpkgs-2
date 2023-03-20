From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: Fix configuration persistence
Date: Mon, 20 Mar 2023 22:57:22 +0000
Message-ID: <219740.r1349508497@nixpkgs.nixlore.dev>
In-Reply-To: <219740@nixpkgs.nixlore.dev>
References: <219740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219740#pullrequestreview-1349508497
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the eval problem has been fixed, and I have no further way to test the intent of the PR, leaving my further review in a neutral state.

Still I'd love to see the wrapper script to be extracted but that would probably require some rewrite of the script, as it refers to `$out` in its current form, which in the extracted form would be possible anymore.
