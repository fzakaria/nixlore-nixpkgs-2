From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Mon, 09 Jan 2023 17:44:30 +0000
Message-ID: <209753.c1376011666@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-1376011666
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `$out` there is a `${placeholder "out"}` that allows you to embed self-reference paths. It should also survive content-addressed derivation conversions as well. Maybe that is good enough?
