From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Fri, 13 Jan 2023 20:24:13 +0000
Message-ID: <209844.c1382350590@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1382350590
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace -f gitkraken`

What do `ldd $(which gitkraken)` and `file $(which gitkraken)` say?
