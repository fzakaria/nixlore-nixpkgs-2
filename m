From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] electron: add passthru.exec & remove bin/electron symlink on darwin
Date: Tue, 09 Aug 2022 21:49:57 +0000
Message-ID: <185050.c1209928571@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050#issuecomment-1209928571
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just realized that with this change you won't have `electron` in `$PATH` on Darwin, maybe there's a better way to handle this?
