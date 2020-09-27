From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.9 -> 3.4.0
Date: Sun, 27 Sep 2020 17:43:31 +0000
Message-ID: <98816.c699665294@nixpkgs.nixlore.dev>
In-Reply-To: <98816@nixpkgs.nixlore.dev>
References: <98816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98816#issuecomment-699665294
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl you are quite right, I forgot to update `minimumOCamlVersion` when I updated `csexp` in https://github.com/NixOS/nixpkgs/pull/98527. Opened https://github.com/NixOS/nixpkgs/pull/98957 to fix it.
