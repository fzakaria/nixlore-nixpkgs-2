From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.topydo: Don't fail build on tests
Date: Wed, 16 Sep 2020 21:38:03 +0000
Message-ID: <98110.c693679510@nixpkgs.nixlore.dev>
In-Reply-To: <98110@nixpkgs.nixlore.dev>
References: <98110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98110#issuecomment-693679510
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here ya go, WFM:

```
checkPhase = ''
  python -m unittest discover
'';
```

no green needed.
