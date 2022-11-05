From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim with ctrlp plugin unable to read/write temporary files
Date: Sat, 05 Nov 2022 02:30:42 +0000
Message-ID: <174420.c1304381139@nixpkgs.nixlore.dev>
In-Reply-To: <174420@nixpkgs.nixlore.dev>
References: <174420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174420#issuecomment-1304381139
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this isn't limited to the ctrlp plugin. I have tried switching to fzf. Works great with Nix on my Mac for work, but on NixOS it fails trying to write/read to the files under `/tmp`. This has something, instead, to do with how vim is being handled in NixOS.
