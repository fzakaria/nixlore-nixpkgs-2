From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Mon, 16 Jan 2023 23:57:16 +0000
Message-ID: <200788.c1384680949@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1384680949
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `RUSTC_BOOTSTRAP = 1;` as a hack, it would allow you to use nightly features on stable rust.
