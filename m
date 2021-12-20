From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] vimPlugins.mini-nvim: init at 2021-12-17
Date: Mon, 20 Dec 2021 17:32:27 +0000
Message-ID: <151300.c998133110@nixpkgs.nixlore.dev>
In-Reply-To: <151300@nixpkgs.nixlore.dev>
References: <151300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151300#issuecomment-998133110
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Christ on a monocycle, this mess is beyond me. Wouldn't it be better if I just closed this and made a fresh PR?

You can delete your local branch, take this change: https://github.com/NixOS/nixpkgs/pull/151300/commits/4cc1374e8abfa9d2f605acdac04f5793c9d1ce48, and `git checkout -b mini.nvim` -- basing on master.

In this PR, you could have did a: `git rebase -i a0bced4e60f62bce58314b2a5faf297e41cf715e` and deleted all other commits except your change.

Could have looked like this: 
![image](https://user-images.githubusercontent.com/75213/146808428-d4131c84-d40e-44e1-9d4f-cc19e431cb19.png)
