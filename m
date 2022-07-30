From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Sat, 30 Jul 2022 09:25:11 +0000
Message-ID: <183904.c1200123618@nixpkgs.nixlore.dev>
In-Reply-To: <183904@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#issuecomment-1200123618
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gravndal I got this when calling `locale` in `nixos-rebuild`:

```
/nix/store/444l2y8kqnnc0l64rykq4fakvqigfisl-locale-glibc-2.34-210/bin/locale: Cannot set LC_CTYPE to default locale: No such file or directory
/nix/store/444l2y8kqnnc0l64rykq4fakvqigfisl-locale-glibc-2.34-210/bin/locale: Cannot set LC_MESSAGES to default locale: No such file or directory
/nix/store/444l2y8kqnnc0l64rykq4fakvqigfisl-locale-glibc-2.34-210/bin/locale: Cannot set LC_ALL to default locale: No such file or directory
```
