From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Mon, 02 May 2022 23:26:54 +0000
Message-ID: <171274.c1115463673@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115463673
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yay!

had to add

```nix
{
  configureFlags = [ "--enable-maintainer-mode" ];
```

now getting

```
No C++ return translation from GstMiniObject* is defined.
```

i need some sleep. happy hacking
