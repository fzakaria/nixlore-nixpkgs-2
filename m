From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel NULL pointer dereference with 5.11.21+
Date: Thu, 27 May 2021 10:19:43 +0000
Message-ID: <124403.c849516093@nixpkgs.nixlore.dev>
In-Reply-To: <124403@nixpkgs.nixlore.dev>
References: <124403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124403#issuecomment-849516093
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
3a:00.0 Network controller: Intel Corporation Wireless-AC 9260 (rev 29)
```


```bash
grep -m1 'model name' /proc/cpuinfo
# model name      : Intel(R) Core(TM) i7-8565U CPU @ 1.80GHz
```

Maybe this is related? https://lore.kernel.org/lkml/095f9639-2708-48bf-bf56-57ab0866dcee@jsigle.com/
