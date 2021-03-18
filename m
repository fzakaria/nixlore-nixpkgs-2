From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior-tui: 0.10.4 -> 0.11.1
Date: Thu, 18 Mar 2021 23:05:28 +0000
Message-ID: <116208.r615942775@nixpkgs.nixlore.dev>
In-Reply-To: <116208@nixpkgs.nixlore.dev>
References: <116208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116208#pullrequestreview-615942775
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/projects/nixpkgs]$ /nix/store/kz525rapbsbn1rqvqc37k9b1ypvb5rg1-taskwarrior-tui-0.11.1/bin/taskwarrior-tui 
[taskwarrior-tui error]: Unable to find executable `task`: No such file or directory (os error 2). Check that taskwarrior is installed correctly and try again.
```

It seems like perhaps this package depends on "taskwarrior" but doesn't actually express that dependency through nix.
