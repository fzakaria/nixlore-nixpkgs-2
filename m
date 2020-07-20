From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credstash: fix nativeBuildInputs
Date: Mon, 20 Jul 2020 21:09:33 +0000
Message-ID: <92561.c661334696@nixpkgs.nixlore.dev>
In-Reply-To: <92561@nixpkgs.nixlore.dev>
References: <92561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92561#issuecomment-661334696
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is failing because you need to replace `nose` with `pytest` in the inputs at the top of the file.
