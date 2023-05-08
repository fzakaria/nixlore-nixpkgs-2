From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Mon, 08 May 2023 21:38:17 +0000
Message-ID: <205954.c1539088771@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1539088771
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news folks! It works now! Without using full steam-run, instead with a very minimum FHS! Please give it a try!

Although the system tray icon still not working:

```
$ result/bin/insync-3.8.5.50499 start --no-daemon 
QApplication: invalid style override passed, ignoring it.
    Available styles: Windows, Fusion
QSystemTrayIcon::setVisible: No Icon set
```

I will give a few more debugging of this before call it known bug and consider we are good to go for this package again!
