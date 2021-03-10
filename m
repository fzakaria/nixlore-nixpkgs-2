From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 2.4.1 -> 2.4.3
Date: Wed, 10 Mar 2021 06:46:50 +0000
Message-ID: <115644.r608376984@nixpkgs.nixlore.dev>
In-Reply-To: <115644@nixpkgs.nixlore.dev>
References: <115644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115644#pullrequestreview-608376984
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115644#issuecomment-794974798)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115644]$ sudo ./results/thermald/bin/thermald --no-daemon
[1615358711][WARN]NO RAPL sysfs present 
[1615358711][MSG]13 CPUID levels; family:model:stepping 0x6:5e:3 (6:94:3)
[1615358711][MSG]Polling mode is enabled: 4
[1615358713][WARN]Thermal DTS: No coretemp sysfs found
[1615358713][MSG]sensor id 0 : No temp sysfs for reading raw temp
[1615358713][MSG]sensor id 0 : No temp sysfs for reading raw temp
[1615358713][MSG]sensor id 0 : No temp sysfs for reading raw temp
[1615358713][MSG]Using config file /nix/store/014kr11wxc5qg0x24z5grswrk9x5l8y2-thermald-2.4.3/etc/thermald/thermal-conf.xml
[1615358713][ERR]Thermal DTS or hwmon: No Zones present Need to configure manually
[1615358713][ERR]No thermal sensors found
[1615358713][ERR]THD engine start failed
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
