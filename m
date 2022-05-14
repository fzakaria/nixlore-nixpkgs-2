From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ploticus: fix
Date: Sat, 14 May 2022 17:15:40 +0000
Message-ID: <173048.c1126778496@nixpkgs.nixlore.dev>
In-Reply-To: <173048@nixpkgs.nixlore.dev>
References: <173048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173048#issuecomment-1126778496
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you get rid of the linux-only restriction and add

```
  makeFlags = [ "CC=cc" ];
```

it builds fine for me on macos 10.15.
