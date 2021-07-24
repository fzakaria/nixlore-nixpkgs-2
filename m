From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sat, 24 Jul 2021 20:23:22 +0000
Message-ID: <131368.c886107111@nixpkgs.nixlore.dev>
In-Reply-To: <131368@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#issuecomment-886107111
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131368` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xplugd

<hr>
Human tested by unplugging the mouse: (that has its own keyboard device)
```
[nix-shell:~/.cache/nixpkgs-review/pr-131368]$ cat << EOF > /tmp/ex
> #!/bin/sh
> echo hi
> EOF
[nix-shell:~/.cache/nixpkgs-review/pr-131368]$ chmod +x /tmp/ex
[nix-shell:~/.cache/nixpkgs-review/pr-131368]$ xplugd -n /tmp/ex
hi
hi
hi
```
