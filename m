From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nmap: script-updatedb crashes
Date: Wed, 12 Apr 2023 19:53:25 +0000
Message-ID: <225910.c1505838223@nixpkgs.nixlore.dev>
In-Reply-To: <225910@nixpkgs.nixlore.dev>
References: <225910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225910#issuecomment-1505838223
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nmap` can't write to the store. Pretty much like every other tool-specific update approach does `--script-updatedb` not work. At first glances a solution would be required that can take a list of scripts and make them available as part of the store.
