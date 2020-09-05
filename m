From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Sat, 05 Sep 2020 16:00:55 +0000
Message-ID: <96222.c687629370@nixpkgs.nixlore.dev>
In-Reply-To: <96222@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#issuecomment-687629370
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to have based your PR on a branch from May in 2019

The `maintainers/maintainer-list.nix` has changed since then, mainly including a `githubId`.

```
nix
    handle = {
      # Required
      name = "Your name";
      email = "address@example.org";
      # Optional
      github = "GithubUsername";
      githubId = your-github-id;
      keys = [{
        longkeyid = "rsa2048/0x0123456789ABCDEF";
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
      }];
    };
```

Just commenting so that you'll be aware of this. I'd rebase on current master and add at least `githubId`
