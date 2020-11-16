From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Mon, 16 Nov 2020 21:36:56 +0000
Message-ID: <98245.c728343738@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-728343738
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there is a temporal relation, I am adding that *volumeicon* and *nm-applet* began crashing as well, but in libglib:

```bash
[67558.407595] traps: volumeicon[28721] trap int3 ip:7f010f6893f5 sp:7ffc62410940 error:0 in libglib-2.0.so.0.6400.5[7f010f64f000+81000]
[67558.424783] traps: .nm-applet-wrap[11177] trap int3 ip:7fe3787293f5 sp:7ffea5eb4930 error:0 in libglib-2.0.so.0.6400.5[7fe3786ef000+81000]
```
