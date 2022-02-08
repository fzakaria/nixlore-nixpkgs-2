From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mat2: fix nautilus-extension
Date: Tue, 08 Feb 2022 18:13:45 +0000
Message-ID: <157544.c1032916175@nixpkgs.nixlore.dev>
In-Reply-To: <157544@nixpkgs.nixlore.dev>
References: <157544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157544#issuecomment-1032916175
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master:
```
$ nix path-info -Sh /nix/store/5y2bfb50pd0izvcmh9hdmckr74l4dmz6-python3.9-mat2-0.12.3/bin/mat2
/nix/store/5y2bfb50pd0izvcmh9hdmckr74l4dmz6-python3.9-mat2-0.12.3	 537.3M
```
this PR:
```
$ nix path-info -Sh /nix/store/hqyidcdjpfgfqx8s70qhm2s6hjbm6966-python3.9-mat2-0.12.3/bin/mat2
/nix/store/hqyidcdjpfgfqx8s70qhm2s6hjbm6966-python3.9-mat2-0.12.3	 537.5M
```
