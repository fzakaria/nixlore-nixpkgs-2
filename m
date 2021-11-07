From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sun, 07 Nov 2021 12:37:46 +0000
Message-ID: <140317.c962603279@nixpkgs.nixlore.dev>
In-Reply-To: <140317@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#issuecomment-962603279
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afraid you'll need to give me a bit of time to have a current staging up & ready to try reproducing this.. if there's urgency someone can always revert (or just set `doCheck = false`)

Not urgent for me. If it makes things simpler you probably can also cherry-pick 85c63a515d21c8fa27a561a9b8a1db5b18118e39 on `staging-next`. That should have most of dependencies prebuilt. It fails the same for me:
```
$ git cherry-pick 85c63a515d21c8fa27a561a9b8a1db5b18118e39
$ nix build -f. openssh -L
...
<similar failure>
```
