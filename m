From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the homepage for Dulwich 0
Date: Fri, 05 Mar 2021 23:59:55 +0000
Message-ID: <115217.c791799653@nixpkgs.nixlore.dev>
In-Reply-To: <115217@nixpkgs.nixlore.dev>
References: <115217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115217#issuecomment-791799653
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fix. Can you amend the commit message to say:

```
python2Packages.dulwich: Fix the homepage
```

The old package is only used for Python 2.7:

https://github.com/NixOS/nixpkgs/blob/54235b9b7d4e942136d2c0f15550e69d336dd0f6/pkgs/top-level/python-packages.nix#L2021-L2024
