From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel rfkill interface changes in 5.11 requiring userspace fixes
Date: Sat, 19 Jun 2021 10:44:16 +0000
Message-ID: <126486.c864389104@nixpkgs.nixlore.dev>
In-Reply-To: <126486@nixpkgs.nixlore.dev>
References: <126486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126486#issuecomment-864389104
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for g-s-d we're already on 40.0.1, which seems to have the fix? Both commits referenced (!232, !234) are there, but maybe I'm misreading.

Not sure if we want to address bluetoothd with #127183, but regardless I have a commit ready.
dd168f3e848aec3fb5f02194efade1be23654561
