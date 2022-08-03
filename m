From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woodpecker-cli: fails to find certs
Date: Wed, 03 Aug 2022 22:17:49 +0000
Message-ID: <184875.c1204541373@nixpkgs.nixlore.dev>
In-Reply-To: <184875@nixpkgs.nixlore.dev>
References: <184875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184875#issuecomment-1204541373
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, here's something I didn't notice:

@abeforgit @ambroisie Are the commands actually *failing*, or is it just logging the error? From my understanding of the code, the function they're unconditionally calling to log the error doesn't exit after doing so.
