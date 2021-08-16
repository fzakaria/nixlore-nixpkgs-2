From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-git: fix strict eval
Date: Mon, 16 Aug 2021 02:53:17 +0000
Message-ID: <134281.c899177002@nixpkgs.nixlore.dev>
In-Reply-To: <134281@nixpkgs.nixlore.dev>
References: <134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134281#issuecomment-899177002
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you can't run nixpkgs-review when the before/after state fails eval. It needs a successful eval for both to compute the list of changed paths.
