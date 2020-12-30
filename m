From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-cpufreq: init at 1.5.1
Date: Wed, 30 Dec 2020 04:12:56 +0000
Message-ID: <106985.c752321359@nixpkgs.nixlore.dev>
In-Reply-To: <106985@nixpkgs.nixlore.dev>
References: <106985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106985#issuecomment-752321359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106985` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- autocpu-freq
```
autocpu-freq.log
143:Ran 0 tests in 0.000s
```
Add ``doCheck = false;`` and a pythonImportsCheck.
