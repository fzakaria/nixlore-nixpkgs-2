From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Mon, 06 Jun 2022 14:52:53 +0000
Message-ID: <176525.c1147537487@nixpkgs.nixlore.dev>
In-Reply-To: <176525@nixpkgs.nixlore.dev>
References: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525#issuecomment-1147537487
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's with a 1-year old channel...

With

```
git log --oneline -1
d85ed9ea2ad Merge pull request #161942 from aaronjheng/mongosh
CommitDate: Mon Jun 6 16:08:30 2022 +0200
```

the old version of macOS succeeds

```
nix-shell -I nixpkgs=/Users/dom/nixpkgs -p python3Packages.jupyterlab_server
```

so it seems to be something to do with macOS 21.5 (or at least something after 19.6)
