From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failure to build `lazy-options.json` on the main branch on x86_64-linux
Date: Mon, 18 Apr 2022 04:28:40 +0000
Message-ID: <169157.c1101083799@nixpkgs.nixlore.dev>
In-Reply-To: <169157@nixpkgs.nixlore.dev>
References: <169157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169157#issuecomment-1101083799
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is fixed by reverting the merge of #124019 (`git revert b6f5bf2cf0393193529b717772684216407b9896 -m 1`)

Unsure what went wrong with the merge commit or merge request: b6f5bf2cf0393193529b717772684216407b9896
