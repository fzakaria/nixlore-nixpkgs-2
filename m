From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Mon, 01 Nov 2021 13:01:47 +0000
Message-ID: <143834.c956212452@nixpkgs.nixlore.dev>
In-Reply-To: <143834@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#issuecomment-956212452
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi That is super weird, meson should only use polkit on permission error and then it would fail even previously because the polkit available in sandbox will not be setuid. Will investigate shortly or revert.
