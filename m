From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: 2020.10.111 -> 2022.4.127
Date: Tue, 30 Aug 2022 10:50:28 +0000
Message-ID: <177228.c1231496555@nixpkgs.nixlore.dev>
In-Reply-To: <177228@nixpkgs.nixlore.dev>
References: <177228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177228#issuecomment-1231496555
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other electron apps work fine (discord for example).
The previous version of p3x-onenote crashed hard in the app itself:
```
(lots of no-name internal p3x-onenote frames)
#33 0x0000562f5ed5d207 _ZN2v88internal9Execution4CallEPNS0_7IsolateENS0_6HandleINS0_6ObjectEEES6_iPS6_ (p3x-onenote + 0x2612207)
#34 0x0000562f5ec5d6de _ZN2v88Function4CallENS_5LocalINS_7ContextEEENS1_INS_5ValueEEEiPS5_ (p3x-onenote + 0x25126de)
...
```
