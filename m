From: "quidome" <quidome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Mon, 16 Nov 2020 16:43:34 +0000
Message-ID: <98245.c728181556@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-728181556
X-GitHub-Login: quidome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience similar crashes in both element and rambox. These are electron apps and they both crash on libgtk:

```
segfault at 18 ip 00007f8256af5460 sp 00007fffdef349e8 error 4 in libgtk-3.so.0.2404.17[7f82568f1000+35b000]
segfault at 18 ip 00007f5ce0a68460 sp 00007ffc3d391cf8 error 4 in libgtk-3.so.0.2404.17[7f5ce0864000+35b000]
```
