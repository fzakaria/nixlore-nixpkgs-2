From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Sat, 04 Feb 2023 05:46:02 +0000
Message-ID: <214383.c1416670465@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416670465
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange that the commit (https://github.com/systemd/systemd-stable/commit/542dbc623e00d55224db30280d90f48d51cdf8f8) is only in systemd v252.2 or later. How could the tpm2 init patch apply.
Edit: I was mislead by github, it is here: https://github.com/systemd/systemd-stable/blob/v251.11/src/shared/tpm2-util.c
