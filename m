From: "mohnishkodnani" <mohnishkodnani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consistently seeing SSL errors across nix commands for multi-user install on MacOS
Date: Mon, 13 Mar 2023 20:46:21 +0000
Message-ID: <200450.c1466931963@nixpkgs.nixlore.dev>
In-Reply-To: <200450@nixpkgs.nixlore.dev>
References: <200450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200450#issuecomment-1466931963
X-GitHub-Login: mohnishkodnani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sloan-dog Did you ever get this to work.
My company uses Netskope as well and getting nix work in a pain. I am not sure where thing break.
I would be interesting in documenting this as well. I have tried to do `sudo -E NIX_SSL_CERT_FILE=<point to netskope cert> nix build` on my MAC sometimes with success. However, in this case doing sudo everytime is a pain.
I have a lot of project specific flakes that use internal private repositories and I have not figured out how to pass this in every scenario to those flakes as well.
