From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sat, 04 Mar 2023 11:23:14 +0000
Message-ID: <218300.c1454706001@nixpkgs.nixlore.dev>
In-Reply-To: <218300@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#issuecomment-1454706001
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eken-beep currently this PR contains 15 commits. Can you please squash so that its only 2 commits

the reason for squash is to have commits that evaluate so that it can be used for automated git bisect to find any regressions.

I can also see that you have a merge with your own branch ( commits appear twice )

maybe simplest way is to do

```
git reset 06365e2b599e852409efa892beff6f22681c1d8d # this is where you started your work
```

then git add maintainers list as first commit 
and changes to all-packages.nix and and wmenu/default.nix as second commit

after that I think if this works for you we should be good
