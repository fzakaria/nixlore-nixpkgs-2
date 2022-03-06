From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-bird-exporter: 1.4.0 -> 1.4.1
Date: Sun, 06 Mar 2022 14:18:04 +0000
Message-ID: <161920.c1059970992@nixpkgs.nixlore.dev>
In-Reply-To: <161920@nixpkgs.nixlore.dev>
References: <161920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161920#issuecomment-1059970992
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, NixOS test failed:

```
bird # [ 1068.441809] bird_exporter[807]: time="2022-02-26T05:34:34Z" level=error msg="dial unix /var/run/bird.ctl: connect: no such file or directory"
```

Looks like bird didn't get started.
