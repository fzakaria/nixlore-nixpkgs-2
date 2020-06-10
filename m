From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20200520 -> 20200609
Date: Wed, 10 Jun 2020 19:28:25 +0000
Message-ID: <89981.c642211159@nixpkgs.nixlore.dev>
In-Reply-To: <89981@nixpkgs.nixlore.dev>
References: <89981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89981#issuecomment-642211159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the security label *sigh*.

> CrossTalk/SRBDS Shows Possibility Of Leaking Information Across Physical CPU Cores

https://www.phoronix.com/scan.php?page=article&item=crosstalk-srbds-vulnerability&num=1

> Ha, Intel were *so proud* of their high throughput RDRAND, and now it turns out they leak the values all over the other cores and the microcode patch to fix it... has a 97% performance hit. As in you get ~1/30th of the performance you used to. Whoops!
> 
> https://www.phoronix.com/scan.php?page=news_item&px=RdRand-3-Percent

https://twitter.com/marcan42/status/1270641885288165378
