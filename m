From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pango: devdoc target is not reproducible
Date: Fri, 09 Apr 2021 19:39:23 +0000
Message-ID: <118910.c816925046@nixpkgs.nixlore.dev>
In-Reply-To: <118910@nixpkgs.nixlore.dev>
References: <118910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118910#issuecomment-816925046
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK managed to reproduce pango not being reproducible at HEAD. With the patch, I cannot get it to fail after multiple attempts, even under `stress(1)` load.
