From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openntpd -s flag deprecated: how can I force synchronization ?
Date: Thu, 04 Feb 2021 12:12:32 +0000
Message-ID: <111899.c773261748@nixpkgs.nixlore.dev>
In-Reply-To: <111899@nixpkgs.nixlore.dev>
References: <111899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111899#issuecomment-773261748
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually my hardware clock assumes it's UTC when it is set to CET time instead
```
sudo hwclock --show --verbose
[sudo] password for teto: 
hwclock from util-linux 2.36.1
System Time: 1612443215.577741
Trying to open: /dev/rtc0
Using the rtc interface to the clock.
Last drift adjustment done at 1612426153 seconds after 1969
Last calibration done at 1612426153 seconds after 1969
Hardware clock is on UTC time
Assuming hardware clock is kept in UTC time.
Waiting for clock tick...
...got clock tick
Time read from Hardware Clock: 2021/02/04 12:53:40
Hw clock time : 2021/02/04 12:53:40 = 1612443220 seconds since 1969
Time since last adjustment is 17067 seconds
Calculated Hardware Clock drift is 0.000000 seconds
2021-02-04 13:53:39.655853+01:00
```
