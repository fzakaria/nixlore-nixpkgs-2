From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manga-ocr: init at 0.1.11
Date: Mon, 05 Jun 2023 16:59:58 +0000
Message-ID: <235797.c1577153045@nixpkgs.nixlore.dev>
In-Reply-To: <235797@nixpkgs.nixlore.dev>
References: <235797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235797#issuecomment-1577153045
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, I didn't do anything special.
As my GPU is disabled, the program loads (and runs) the model on the CPU as per the following:
https://github.com/kha-white/manga-ocr/blob/master/manga_ocr/ocr.py#L18-L25
It also looks like there is an option in the cli to force the model to CPU:
https://github.com/kha-white/manga-ocr/blob/master/manga_ocr/run.py#L50
