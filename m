From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.3 -> 6.3-p20220507
Date: Mon, 23 May 2022 19:14:42 +0000
Message-ID: <172734.r982242353@nixpkgs.nixlore.dev>
In-Reply-To: <172734@nixpkgs.nixlore.dev>
References: <172734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172734#pullrequestreview-982242353
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I rebuilt my x86_64 NixOS 22.05 machines with this PR and did not encounter issues using `htop`. I skimmed the ncurses diff and didn't see anything unusual. I confirmed that `convert_strings` was changed.

Reviewed-by: ivan <ivan@users.noreply.github.com>
