From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Disable GRUB by default
Date: Sun, 01 May 2022 19:02:40 +0000
Message-ID: <171149.c1114310284@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149#issuecomment-1114310284
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sourcehut and image-contents(???) test fails, but seems to be unrelated to the changes made in this PR.
installer ``simpleUefiGrub`` seems to try to rebuild grub and fails at recompiling autotools, automake, and binutils. Might be related to #170121.
