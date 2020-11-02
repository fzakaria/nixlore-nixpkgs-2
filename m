From: "gsnewmark" <gsnewmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Mon, 02 Nov 2020 17:13:35 +0000
Message-ID: <98245.c720606051@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-720606051
X-GitHub-Login: gsnewmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error kinda reproduces for me after the update to 20.09, but it never crashed before in 20.03:
```
[пн лис  2 18:58:09 2020] slack[15615]: segfault at 18 ip 00007ff5d44ba460 sp 00007ffcd3913738 error 4 in libgtk-3.so.0.2404.17[7ff5d42b6000+35b000]
[пн лис  2 18:58:09 2020] Code: 1f 84 00 00 00 00 00 0f 1f 00 48 8b 47 18 48 8b 40 10 c3 0f 1f 80 00 00 00 00 48 8b 47 18 48 8b 78 20 e9 23 2c ea ff 0f 1f 00 <48> 8b 47 18 48 8b 40 20 c3 0f 1f 80 00 00 00 00 48 83 ec 08 e8 27
```
What I've noticed is that the crash happens right after I receive a message (not all of them though, today it happened only twice). I can see the notification for message, but right after it the Slack crashes.
