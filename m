From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Sun, 27 Mar 2022 17:08:26 +0000
Message-ID: <165484.c1079972169@nixpkgs.nixlore.dev>
In-Reply-To: <165484@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#issuecomment-1079972169
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do an interactive rebase:

```shell
$ git rebase -i master
```

Then mark all of the commits `edit`. When you save and quit the editor, you’ll get dropped into a shell and git should give you instructions on how to proceed.
