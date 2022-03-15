From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Tue, 15 Mar 2022 12:58:31 +0000
Message-ID: <163705.r910161600@nixpkgs.nixlore.dev>
In-Reply-To: <163705@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#pullrequestreview-910161600
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered separating into 3 files: `tdesktop/generic.nix`, `tdesktop/default.nix`, `tdesktop/beta.nix`? Won't it grow into too much `if` statements with future releases if not separated?
