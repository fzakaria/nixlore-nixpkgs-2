From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: init at 1.9.2-1
Date: Wed, 05 Apr 2023 11:25:02 +0000
Message-ID: <224794.c1497327704@nixpkgs.nixlore.dev>
In-Reply-To: <224794@nixpkgs.nixlore.dev>
References: <224794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224794#issuecomment-1497327704
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw that you're working on the master branch, which is not recommended by [the manual](https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes). I would suggest creating a branch for each PR, i.e.

```bash
git checkout -b bilibili-init
```

so that you can work on each of them without conflicts.
