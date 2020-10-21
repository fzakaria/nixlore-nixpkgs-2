From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imgbrd-grabber: init at 7.3.2
Date: Wed, 21 Oct 2020 14:22:01 +0000
Message-ID: <101048.c713613643@nixpkgs.nixlore.dev>
In-Reply-To: <101048@nixpkgs.nixlore.dev>
References: <101048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101048#issuecomment-713613643
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Any thoughts on the transition from binary -> source builds here?
@Bionus recommended using the [package.sh](https://github.com/Bionus/imgbrd-grabber/blob/e922b5d7425ca51f917e24f525579b3c17e14120/scripts/package.sh) script, which seemed fine after I patched the shebang and `rsync` binary.

Sort of paranoid on whether I'm missing anything else, or if the `post*` stages could be any more idiomatic, etc.
