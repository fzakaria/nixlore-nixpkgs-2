From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yamale: init at 3.0.4
Date: Wed, 21 Oct 2020 04:19:46 +0000
Message-ID: <101208.r513295466@nixpkgs.nixlore.dev>
In-Reply-To: <101208@nixpkgs.nixlore.dev>
References: <101208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101208#pullrequestreview-513295466
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also looks like it can be used as a cli tool https://github.com/23andMe/Yamale#command-line

please add the following to `all-packages.nix`
```
  yamale = with python3Packages; toPythonApplication yamale;
```

this addition should be amended to the addition commit
