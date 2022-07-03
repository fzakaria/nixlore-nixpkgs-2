From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sun, 03 Jul 2022 20:04:04 +0000
Message-ID: <165188.r1026891114@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#pullrequestreview-1026891114
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please rebase your PR instead of merging `master`.

Code wise I think the code looks mostly fine. My suggestion is to get this merged even if there is known bugs in the NVIDIA driver/X.org. This will allow users to test this feature easier.

That is, unless this PR breaks the users that are not using this feature, but it doesn't look so.
