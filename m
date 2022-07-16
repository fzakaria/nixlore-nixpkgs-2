From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `allowBroken` does not take effect
Date: Sat, 16 Jul 2022 01:03:07 +0000
Message-ID: <181666.c1186044350@nixpkgs.nixlore.dev>
In-Reply-To: <181666@nixpkgs.nixlore.dev>
References: <181666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181666#issuecomment-1186044350
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you have to use the `--impure` flag otherwise nothing from your home or env vars are read
