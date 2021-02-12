From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvm_11: patch to recognize Genode platform triples
Date: Fri, 12 Feb 2021 16:30:52 +0000
Message-ID: <112278.c778298696@nixpkgs.nixlore.dev>
In-Reply-To: <112278@nixpkgs.nixlore.dev>
References: <112278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112278#issuecomment-778298696
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you create you branches from upstream that does not work.

Why? I think you used something else (in this case the remote named `origin` points to the upstream repository). If Git doesn't know a URL to push directly to Nixpkgs then there should be no way you'll accidentally push to it (in theory external tools could do strange things and you could have scripts/aliases that provide the URL directly but these would be super uncommon edge-cases). And `--force-with-lease` wouldn't've changed anything here (it only reduces the risks of using `--force` a bit).
