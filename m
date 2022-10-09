From: "circular17" <circular17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazpaint: Mark as broken
Date: Sun, 09 Oct 2022 08:33:40 +0000
Message-ID: <181093.c1272488923@nixpkgs.nixlore.dev>
In-Reply-To: <181093@nixpkgs.nixlore.dev>
References: <181093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181093#issuecomment-1272488923
X-GitHub-Login: circular17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried reproducing the error without success.

I notice that the version indicated in the nix file is 7.2 whereas latest version is 7.2.2. Maybe the bug is fixed already?

If you still get the error, you can try building in Debug mode instead of Release to get more information.
That would be using ``--build-mode=Debug`` option in ``lazbuild`` command.

Note that the binary would end up in a different directory, namely ``lazpaint/debug/x86_64*.nosync/``
