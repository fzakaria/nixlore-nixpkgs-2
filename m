From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Fri, 21 Aug 2020 18:02:48 +0000
Message-ID: <95605.r472683998@nixpkgs.nixlore.dev>
In-Reply-To: <95605@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#pullrequestreview-472683998
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make a commit per package addition/update, should be:
```
python3Packages.pooch: init at 1.0.0
python3Packages.librosa: 0.7.2 -> 0.8.0
```

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) when creating commits.
