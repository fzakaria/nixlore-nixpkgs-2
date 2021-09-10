From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.54.0 -> 1.55.0
Date: Fri, 10 Sep 2021 08:12:44 +0000
Message-ID: <137198.c916719093@nixpkgs.nixlore.dev>
In-Reply-To: <137198@nixpkgs.nixlore.dev>
References: <137198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137198#issuecomment-916719093
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you mean `until` instead of `unless` ?

I really wonder why it's trying to compile curl.
Perhaps we can try the fix that has been applied https://github.com/NixOS/nixpkgs/pull/135030/files
so that it uses curl from the environment rather than trying to compile it.
