From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build without valgrind
Date: Mon, 12 Jun 2023 08:11:51 +0000
Message-ID: <236688.c1586811008@nixpkgs.nixlore.dev>
In-Reply-To: <236688@nixpkgs.nixlore.dev>
References: <236688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236688#issuecomment-1586811008
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(my +1 on merging still holds, to be clear)

This is just a terminology confusion, as meson's "run-time" apparently means our `buildInputs` (i.e. not `nativeBuildInputs`).  Packages depending on valgrind normally use headers to do minor changes, e.g. inserting special marks into the code that the valgrind interpreter can recognize.
