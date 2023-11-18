From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sat, 18 Nov 2023 11:27:18 +0000
Message-ID: <241534.c1817483000@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1817483000
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just landed here due to the deprecation notice:

```
trace: warning: The option set for `boot.loader.raspberrypi` has been recommended against
for years, and is now formally deprecated.
```

If I am understanding the comments around here the solution isn't as simple as just as replacing the raspberry-related settings with:

```
boot.loader.generic-extlinux-compatible.enable = true;
```

What are the steps to migrate? @SFrijters I am also booting from SSD and I also remember a painful experience making it work, which steps did you follow to migrate? I don't have a need for device tree overlays though.
