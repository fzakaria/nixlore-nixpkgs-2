From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Build and install manpage
Date: Tue, 08 Jun 2021 22:36:45 +0000
Message-ID: <126275.c857227222@nixpkgs.nixlore.dev>
In-Reply-To: <126275@nixpkgs.nixlore.dev>
References: <126275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126275#issuecomment-857227222
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before
```
├── bin
│   └── flashrom
├── include
│   └── libflashrom.h
├── lib
│   ├── libflashrom.so -> libflashrom.so.1
│   ├── libflashrom.so.1 -> libflashrom.so.1.0.0
│   ├── libflashrom.so.1.0.0
│   └── pkgconfig
│       └── flashrom.pc
└── sbin -> bin
```

After

```
├── bin
│   └── flashrom
├── include
│   └── libflashrom.h
├── lib
│   ├── libflashrom.so -> libflashrom.so.1
│   ├── libflashrom.so.1 -> libflashrom.so.1.0.0
│   ├── libflashrom.so.1.0.0
│   └── pkgconfig
│       └── flashrom.pc
├── sbin -> bin
└── share
    └── man
        └── man8
            └── flashrom.8.gz
```
