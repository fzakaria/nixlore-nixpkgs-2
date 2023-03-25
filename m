From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] passphrase2pgp: 1.2.1 -> 1.3.0, add check
Date: Sat, 25 Mar 2023 22:18:50 +0000
Message-ID: <223114.c1483935220@nixpkgs.nixlore.dev>
In-Reply-To: <223114@nixpkgs.nixlore.dev>
References: <223114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223114#issuecomment-1483935220
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple test you can implement in the package definition (checkPhase)
```
passphrase2pgp -a  -u 1000 -i <(echo test) | md5sum
```
equals to ```6a239061fc8bc9d1c4b896d7423b922f```
