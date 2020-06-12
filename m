From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:48:30 +0000
Message-ID: <89689.c643127326@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#issuecomment-643127326
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we can go back to patching out the version information and just showing blanks on -V

I have [a local expression](https://gist.github.com/IvarWithoutBones/f3b9c72c1fff7f05cb76407027d08875) which does none of the git patching, and doesn't have `leaveDotGit` enabled. However, it still outputs the following when executing it with the `-V` flag:
```
minipro version 0.4dev     A free and open TL866XX programmer
Build date:     2020-06-12 07:43:54 +0000
Commit date:    2019-10-19 23:38:37 +0000
Git commit:     5c397ebf4b5e736c31f4469821895bcc1bd38d69
Git branch:     tag: 0.4, refs/keep-around/5c397ebf4b5e736c31f4469821895bcc1bd38d69
```

I think we don't need to worry about that at all.
