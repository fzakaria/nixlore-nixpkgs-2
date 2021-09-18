From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.8.6 -> 1.10.1 (fix build + security)
Date: Sat, 18 Sep 2021 17:50:27 +0000
Message-ID: <138445.c922346534@nixpkgs.nixlore.dev>
In-Reply-To: <138445@nixpkgs.nixlore.dev>
References: <138445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138445#issuecomment-922346534
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
Has header "sys/stat.h" : YES 
Has header "fcntl.h" : YES 
Has header "sys/io.h" : NO 

meson.build:129:2: ERROR: Assert failed: Needed header not found
```

Don't know if we ever had this working on darwin.
