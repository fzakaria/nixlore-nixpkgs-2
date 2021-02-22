From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Mon, 22 Feb 2021 03:57:47 +0000
Message-ID: <112951.r594994550@nixpkgs.nixlore.dev>
In-Reply-To: <112951@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#pullrequestreview-594994550
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change LGTM

Builds, seem to work

only rippled crashes when i start it. is that expected? it might work with the nixos module. sadly there is no test

```
[nix-shell:~/.cache/nixpkgs-review/pr-112951-1]$ rippled 
Loading: "/etc/opt/ripple/rippled.cfg"
Failed to read '"/etc/opt/ripple/rippled.cfg"'.2: No such file or directory
terminate called after throwing an instance of 'std::runtime_error'
  what():  Can not create "/var/opt/ripple"
Aborted (core dumped)
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
