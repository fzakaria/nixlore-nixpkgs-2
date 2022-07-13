From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffcast: fix cross-compilation
Date: Wed, 13 Jul 2022 09:03:30 +0000
Message-ID: <178351.c1182962006@nixpkgs.nixlore.dev>
In-Reply-To: <178351@nixpkgs.nixlore.dev>
References: <178351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178351#issuecomment-1182962006
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, I overlooked that .ffcast-wrapped has #!/bin/bash in it's script. You need to add bash to buildInputs to ensure the shebang is properly rewritten.

But it's properly rewritten:
```
$ cat result/bin/.ffcast-wrapped | grep "bin/bash"
#!/nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16/bin/bash
```

What is wrong with it?
