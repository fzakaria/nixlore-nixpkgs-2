From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejagnu: disable tests on aarch64-darwin
Date: Tue, 10 Jan 2023 16:29:05 +0000
Message-ID: <210058.c1377529168@nixpkgs.nixlore.dev>
In-Reply-To: <210058@nixpkgs.nixlore.dev>
References: <210058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210058#issuecomment-1377529168
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, this is *only* on aarch64-darwin (with the sandbox disabled), and not x86_64? Ugh. (Enabling the sandbox fixes it, as I said earlier, but that doesn't help here...)

I'd say this is probably the best fix for now, if we'd rather not block -next...
