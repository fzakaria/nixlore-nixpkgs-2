From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 7zz: 21.01 -> 21.04
Date: Thu, 11 Nov 2021 08:55:15 +0000
Message-ID: <145031.c966105204@nixpkgs.nixlore.dev>
In-Reply-To: <145031@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031#issuecomment-966105204
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ⬇️ Suggested change
> -    install -Dm444 -t $out/share/doc/${pname} ../../../../DOC/*.txt
> +    install -Dm444 -t $out/share/doc/7zz ../../../../DOC/*.txt

Why? If the pname changes, we're likely to want the directory to change too.
