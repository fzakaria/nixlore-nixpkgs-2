From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Sun, 13 Jun 2021 02:02:58 +0000
Message-ID: <93897.c860138813@nixpkgs.nixlore.dev>
In-Reply-To: <93897@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#issuecomment-860138813
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that a change in `sip` caused the error, I added a patch in the package (for some reason, the build script ignores one command line option if the `sip` executable is called `sip5`).

Hmm, can I call ofborg myself?

@ofborg eval
