From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Mon, 07 Mar 2022 19:57:19 +0000
Message-ID: <156510.c1061076973@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1061076973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, putting the main parts (the dynamic libs) into a non-default output (in the --prefix= sense) is risky.  At least that's my old experience.  Many build scripts can get surprised by differing prefixes of different parts.
