From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KiCad: 5.1.12 -> 6.0.0; and a bunch of cleanup
Date: Sat, 25 Dec 2021 22:43:17 +0000
Message-ID: <152149.c1001080365@nixpkgs.nixlore.dev>
In-Reply-To: <152149@nixpkgs.nixlore.dev>
References: <152149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152149#issuecomment-1001080365
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we just use `wxGTK = wxGTK31-gtk3` and `wxPython = wxPython_4_1` with no `if (stable) ... else ...` ?
