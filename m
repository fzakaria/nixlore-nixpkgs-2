From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Fri, 04 Jun 2021 15:08:43 +0000
Message-ID: <125545.c854801130@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-854801130
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the relevant output in dmesg.
```
[  298.329808] QQmlThread[2372]: segfault at 0 ip 00007f26f3dc71d0 sp 00007f26b1b590a8 error 4 in libQt5Qml.so.5.15.2[7f26f3bc1000+2f3000]
[  298.329855] Code: 89 6b 10 e9 27 ff ff ff 66 90 48 c7 43 10 00 00 00 00 e9 18 ff ff ff e8 de a9 df ff 66 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 <48> 8b 06 48 89 07 48 85 c0 74 05 f0 83 40 08 01 c3 90 66 66 2e 0f
```
