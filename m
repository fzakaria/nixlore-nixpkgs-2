From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gajim: No emojis
Date: Thu, 29 Jun 2023 12:25:10 +0000
Message-ID: <222438.c1613071444@nixpkgs.nixlore.dev>
In-Reply-To: <222438@nixpkgs.nixlore.dev>
References: <222438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222438#issuecomment-1613071444
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, I'm also in with the `stable` channel … :-/

```sh
$ ll /var/run/current-system/sw/share/gtk-3.0/emoji/
total 452
-r--r--r-- 1 root root 131515  1. Jan 1970  de.gresource
-r--r--r-- 1 root root 117840  1. Jan 1970  es.gresource
-r--r--r-- 1 root root 106508  1. Jan 1970  fr.gresource
-r--r--r-- 1 root root  96516  1. Jan 1970  zh.gresource

$ gtk-launch --version
3.24.37
```

After the good investigation from @davidak it seems a `gtk` issue, right?
So maybe @bobby285271 or @simplejack-src could take a look here?

Thanks in advane + KR
