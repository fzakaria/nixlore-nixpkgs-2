From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaks: 20190914.0 -> 20201014.0
Date: Sun, 07 Feb 2021 10:28:12 +0000
Message-ID: <112258.r584998932@nixpkgs.nixlore.dev>
In-Reply-To: <112258@nixpkgs.nixlore.dev>
References: <112258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112258#pullrequestreview-584998932
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112258#issuecomment-774648504)
- [ ] all depending packages build
- [x] library tested on x86_64
```bash
...ew/pr-112258]$ ./results/swaks/bin/swaks
To: mail@fabian-affolter.ch
=== Trying mail.fabian-affolter.ch:25...
=== Connected to mail.fabian-affolter.ch.
<-  220 mail.affolter-engineering.ch ESMTP; Sun, 7 Feb 2021 11:20:52 +0100
 -> EHLO builder004.dz.affolter-engineering.ch
<-  250-mail.affolter-engineering.ch Hello b3htaa.affolter-engineering.ch [10.12.157.4], pleased to meet you
<-  250-ENHANCEDSTATUSCODES
<-  250-PIPELINING
<-  250-8BITMIME
<-  250-SIZE 52430000
<-  250-DSN
<-  250-AUTH LOGIN PLAIN
<-  250-STARTTLS
<-  250-DELIVERBY
<-  250 HELP
 -> MAIL FROM:<fabian@builder004.dz.affolter-engineering.ch>
<** 553 5.1.8 <fab@builder004.dz.affolter-engineering.ch>... Domain of sender address fabian@builder004.dz.affolter-engineering.ch does not exist
 -> QUIT
<-  221 2.0.0 mail.affolter-engineering.ch closing connection
=== Connection closed with remote host.
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
