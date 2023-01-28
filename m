From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: box64 with dynarec fails to run almost anything and without dynarec not much more
Date: Sat, 28 Jan 2023 18:20:19 +0000
Message-ID: <213197.c1407456796@nixpkgs.nixlore.dev>
In-Reply-To: <213197@nixpkgs.nixlore.dev>
References: <213197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213197#issuecomment-1407456796
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with `ncdu` and interestingly, the only combinations that works are:
box64 (21.11) running ncdu (21.05 and not newer) with or without dynarec.
box64 (**unstable**) running ncdu (**21.11** and not newer) with or without dynarec.
