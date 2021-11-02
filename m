From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper produces wrapper script with bad interpreter?
Date: Tue, 02 Nov 2021 19:16:27 +0000
Message-ID: <143323.c958093463@nixpkgs.nixlore.dev>
In-Reply-To: <143323@nixpkgs.nixlore.dev>
References: <143323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143323#issuecomment-958093463
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Generally this is because an older version of glibc is loaded by your system, then the binary wants the version that it was built against.

But why isn't the GLIBC in the dependencies? Isn't that the exact thing that nix
"solved"?
