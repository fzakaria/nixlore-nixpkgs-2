From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 20:12:51 +0000
Message-ID: <182807.c1198587001@nixpkgs.nixlore.dev>
In-Reply-To: <182807@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#issuecomment-1198587001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gnu-config seemed to be breaking when passed the nonstandard suffixes, but this doesn't seem to be a problem anymore

`gnu-config` treats anything after `-gnuabi` or `-eabi` as a comment:

```
$ result/config.sub powerpc64-linux-gnuabicrazypants
powerpc64-unknown-linux-gnuabicrazypants
```
