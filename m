From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing desktop file for vim
Date: Fri, 05 Feb 2021 19:22:56 +0000
Message-ID: <89431.c774238221@nixpkgs.nixlore.dev>
In-Reply-To: <89431@nixpkgs.nixlore.dev>
References: <89431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89431#issuecomment-774238221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stale bot is bad.

I disagree. Since the first time I saw this issue I noticed that on my machine I have `vim_configurable` installed and I do have:

```
ls -l /run/current-system/sw/share/applications/vim.desktop
lrwxrwxrwx 1 root root 100 Jan  1  1970 /run/current-system/sw/share/applications/vim.desktop -> /nix/store/83fqsays841i30hi0szvs7kxj87vvqq8-vim_configurable-8.2.1522/share/applications/vim.desktop
```

@dmarcoux perhaps this issue was resolved on an update to the channels and you need to update your channels?
