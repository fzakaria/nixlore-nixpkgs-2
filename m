From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use remote $PATH in buildHostCmd
Date: Wed, 10 Feb 2021 13:34:44 +0000
Message-ID: <107684.c776709157@nixpkgs.nixlore.dev>
In-Reply-To: <107684@nixpkgs.nixlore.dev>
References: <107684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107684#issuecomment-776709157
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, but I don't think that the solution is working as expected. Did you test this?
```console
$ BAR=3 env FOO='$BAR' bash -c 'echo $FOO'
$BAR
```
