From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Tue, 24 Aug 2021 13:51:30 +0000
Message-ID: <134917.c904661420@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-904661420
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my experience 8G with `--cores 4` will be risky for some big builds (e.g. Firefox and I suspect gcc as well), even though it's plenty for most cases (e.g. `linux`).

`--cores 1` did the trick.
