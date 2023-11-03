From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clilol: init at 1.0.4
Date: Fri, 03 Nov 2023 18:05:44 +0000
Message-ID: <240994.c1792904548@nixpkgs.nixlore.dev>
In-Reply-To: <240994@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994#issuecomment-1792904548
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `clilol --version` outputs `clilol version dev`. I think this line needs to be patched: https://git.mcornick.dev/mcornick/clilol/src/branch/main/cmd/root.go#L69

We can set it with ldflags :D (it's set now)
