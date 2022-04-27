From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Alternative lisp modules
Date: Wed, 27 Apr 2022 08:06:07 +0000
Message-ID: <170149.c1110683459@nixpkgs.nixlore.dev>
In-Reply-To: <170149@nixpkgs.nixlore.dev>
References: <170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170149#issuecomment-1110683459
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed the asd conflict resolution code because it was too slow.
- Fixed eval time of big packages by removing slow code, so could remove the generic-cl hax from sqlite.lisp
