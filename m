From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imap-tools: 0.37.0 -> 0.38.1
Date: Mon, 22 Feb 2021 12:17:07 +0000
Message-ID: <113995.r595289301@nixpkgs.nixlore.dev>
In-Reply-To: <113995@nixpkgs.nixlore.dev>
References: <113995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113995#pullrequestreview-595289301
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113995#issuecomment-783323834)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113995/results/python38Packages.imap-tools/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import imap_tools
>>> with imap_tools.MailBox('mail.fabian-affolter.ch').login(username, password) as mailbox:
...     subjects = [msg.subject for msg in mailbox.fetch()]
... 

[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
