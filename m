From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-swap: ensure monero-cli is available
Date: Wed, 05 Jul 2023 00:21:37 +0000
Message-ID: <241574.c1620854004@nixpkgs.nixlore.dev>
In-Reply-To: <241574@nixpkgs.nixlore.dev>
References: <241574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241574#issuecomment-1620854004
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for coming around !

Generally people prefer that you separate adding yourself as a maintainer in a new commit. The idea being that those simple commits can be ignored from analysis when something goes wrong.

Around adding the wrap with monero cli, i have a question more really. Shouldnt this be done in a module ?
My understanding was that you wouldnt really use the cli standalone, you would need to run swapd in a systemd process and that would have to have access to erigon and monero .
Did i misunderstand ? Is there a way to use this without having a swapd run in the background ?
