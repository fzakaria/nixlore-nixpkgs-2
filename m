From: "thytom" <thytom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc fails to find "-lattiny2313" when "-mmcu=attiny2313" is provided
Date: Wed, 16 Apr 2025 12:50:18 +0000
Message-ID: <193772.c2809492403@nixpkgs.nixlore.dev>
In-Reply-To: <193772@nixpkgs.nixlore.dev>
References: <193772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193772#issuecomment-2809492403
X-GitHub-Login: thytom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running ulordjames' reproduction example on all the targets `avr-gcc` 14.2.1 supports, I found that the following list of MCUs experience this fault:

```
at90c8534
at90s1200
at90s4414
at90s4434
at90s8515
at90s8535
attiny10
attiny11
attiny12
attiny13
attiny13a
attiny15
attiny1614
attiny1616
attiny1617
attiny20
attiny212
attiny214
attiny2313
attiny2313a
attiny24
attiny24a
attiny25
attiny261
attiny261a
attiny28
attiny3214
attiny3216
attiny3217
attiny4
attiny40
attiny412
attiny414
attiny416
attiny417
attiny5
attiny814
attiny816
attiny817
attiny9
atxmega16e5
atxmega32x1
avr1
avrtiny
avrxmega1
avrxmega3
```
