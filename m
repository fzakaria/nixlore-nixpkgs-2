From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add new 'seccomp' library
Date: Mon, 16 Nov 2020 04:58:10 +0000
Message-ID: <103952.c727734343@nixpkgs.nixlore.dev>
In-Reply-To: <103952@nixpkgs.nixlore.dev>
References: <103952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103952#issuecomment-727734343
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped If you want to try the Python library, please check out this branch and try it:

```bash
$ cd /path/to/nixpkgs

$ nix-shell -p 'python3.withPackages (ps: [ ps.seccomp ])'

[nix-shell:~]$ python
Python 3.8.6 (default, Sep 23 2020, 13:54:27)
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import seccomp
>>> dir(seccomp)
...
```
