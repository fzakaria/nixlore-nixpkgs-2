From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.19.4-0 -> 1.20.1-0
Date: Mon, 24 Jul 2023 21:11:29 +0000
Message-ID: <245230.c1648618356@nixpkgs.nixlore.dev>
In-Reply-To: <245230@nixpkgs.nixlore.dev>
References: <245230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245230#issuecomment-1648618356
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated my personal instance to `1.20.1-0` as well now, notably without #241497.

I am getting the expected error log:
```
[E] Unable to update WORK_PATH=/var/lib/gitea to config "/var/lib/gitea/custom/conf/app.ini": failed to save "/var/lib/gitea/custom/conf/app.ini": open /var/lib/gitea/custom/conf/app.ini: permission denied
You must set it manually, otherwise there might be bugs when accessing the git repositories.
```

And the service does not crash, and instead continues to run just fine, as expected :+1:
