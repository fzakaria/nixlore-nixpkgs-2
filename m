From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Sat, 04 Feb 2023 00:19:25 +0000
Message-ID: <212199.c1416551803@nixpkgs.nixlore.dev>
In-Reply-To: <212199@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#issuecomment-1416551803
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked by running the test interactively on my aarch64-linux hardware: On the tty keyboard works fine, the moment Miriway is launched it stops being accepted. Not sure what's going wrong there or how to fix it, but since it still works fine on x86_64-linux *and* natively on my aarch64-linux hardware, I've just marked the test broken on ARM for now.

It's not ideal, but I daily-drive Miriway on my ARM laptop so it should hopefully be fine?
