From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: remove dependence on git
Date: Mon, 13 Jun 2022 14:14:08 +0000
Message-ID: <174070.c1153974124@nixpkgs.nixlore.dev>
In-Reply-To: <174070@nixpkgs.nixlore.dev>
References: <174070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174070#issuecomment-1153974124
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the proper fix is to remove git from logseq's installed bits and use the packaged git? That way logseq will benefit from security patches in git.
