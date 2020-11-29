From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.0.6 -> 1.1.1
Date: Sun, 29 Nov 2020 21:08:09 +0000
Message-ID: <105312.c735454081@nixpkgs.nixlore.dev>
In-Reply-To: <105312@nixpkgs.nixlore.dev>
References: <105312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105312#issuecomment-735454081
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this new opencc version introduces API change. We probably want to update librime first.

The compilation error was addressed in https://github.com/rime/librime/commit/beae5b1d4e990aeb05eb86db5eefec50fa03750b
