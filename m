From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Thu, 19 Jan 2023 07:33:48 +0000
Message-ID: <181787.c1396551803@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1396551803
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, last hurdle passed - no more need for the redundant `cargo-lock.patch`. I grepped the codebase for instances of `cargoRoot = ` and found some good examples to reference.

Things seem to be building on ARM mac + intel linux for me. I don't have a convenient intel mac to test on at this moment.
