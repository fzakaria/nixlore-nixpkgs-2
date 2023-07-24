From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: use mesonEmulatorHook for cross compilation
Date: Mon, 24 Jul 2023 17:03:40 +0000
Message-ID: <245124.c1648280968@nixpkgs.nixlore.dev>
In-Reply-To: <245124@nixpkgs.nixlore.dev>
References: <245124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245124#issuecomment-1648280968
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meh, too bad we have to use an emulator, it prevents any non-emulator supported platform from working. But LGTM, and tested that x86 -> aarch64 compile is working.
