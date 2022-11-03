From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Thu, 03 Nov 2022 13:23:06 +0000
Message-ID: <199212.r1166885475@nixpkgs.nixlore.dev>
In-Reply-To: <199212@nixpkgs.nixlore.dev>
References: <199212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199212#pullrequestreview-1166885475
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per https://github.com/NixOS/nixpkgs/pull/196144#discussion_r999897390, can you remove `fmt_7` as a dependency (since there's no option to disable it, and we may be better off to continue using Google's version)?
