From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Thu, 08 Sep 2022 17:00:51 +0000
Message-ID: <190218.c1240981020@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218#issuecomment-1240981020
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, this `sord` bump might fix the problem, but I can't test the compilation of all dependent packages, because it seems that pretty much all graphical applications in nixpkgs are transiently dependent on it...
```
[0/15802 built, 4/1803/12165 copied (27192.0/158123.0 MiB), 20484.4/75107.6 MiB DL]
```

Should I put the `sord` bump into a separate PR?
(list of updated packages: https://ytrizja.de/misc/745fafab79d09add7e1cd3644dd4b28bad0db3de681fb4c676d199f0f56336ff.log)
