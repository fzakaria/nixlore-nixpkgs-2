From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Tue, 11 Aug 2020 10:12:15 +0000
Message-ID: <94930.r464930065@nixpkgs.nixlore.dev>
In-Reply-To: <94930@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#pullrequestreview-464930065
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff LGTM, but I'd only kindly ask to make the last commit message a bit more precise:

```
python2Packages.scikits-odes: disable

Ever since we added KLU support to sundials (#94930),
it stopped building while the Python 3 versions didn't
break. Python 2 is EOL.
```
