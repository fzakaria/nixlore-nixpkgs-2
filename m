From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: remove win64 workaround to fix aarch64-darwin
Date: Sat, 27 Feb 2021 05:19:20 +0000
Message-ID: <114530.c787008133@nixpkgs.nixlore.dev>
In-Reply-To: <114530@nixpkgs.nixlore.dev>
References: <114530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114530#issuecomment-787008133
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added another commit to also apply this to Python 2.7. Not many things work for me with 2.7, but it fixed `cjson` and maybe it fixes some other things that still depend on older Python.
