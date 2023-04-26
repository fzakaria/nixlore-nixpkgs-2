From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGSEGV in digiKam 7.9.0
Date: Wed, 26 Apr 2023 21:31:31 +0000
Message-ID: <228380.c1524070247@nixpkgs.nixlore.dev>
In-Reply-To: <228380@nixpkgs.nixlore.dev>
References: <228380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228380#issuecomment-1524070247
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce issue on current staging-next

```
digikam --version                                                  Wed 26 Apr 2023 03:30:30 PM CST
digikam 7.9.0
fish: Job 1, 'digikam --version' terminated by signal SIGSEGV (Address boundary error)
```

However application launches and runs correctly. :O
