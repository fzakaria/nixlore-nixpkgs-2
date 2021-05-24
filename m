From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Mon, 24 May 2021 00:51:18 +0000
Message-ID: <124175.r666327013@nixpkgs.nixlore.dev>
In-Reply-To: <124175@nixpkgs.nixlore.dev>
References: <124175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124175#pullrequestreview-666327013
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Underlying issue was caused by ffmpeg 4.3.2 -> 4.4 update: 72354f8ec17b76e70faf2f6b1f1e7ae9a3b9e3c5

Also filed an issue upstream: https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/258

The workaround in this PR is fine with me, we'd just need to add a comment with a short explanation of the issue.
