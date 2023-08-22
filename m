From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.2.5 -> 0.3.1
Date: Tue, 22 Aug 2023 21:37:16 +0000
Message-ID: <250565.c1688964923@nixpkgs.nixlore.dev>
In-Reply-To: <250565@nixpkgs.nixlore.dev>
References: <250565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250565#issuecomment-1688964923
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @9p4 !
It works fine now !

Only problem: it spams the following error:
```
(missioncenter:31136): MissionCenter::SysInfo-CRITICAL **: 23:36:16.938: Gatherer is no longer running: (Unknown, 127). Restarting...
sh: line 1: missioncenter-gatherer: command not found
```
However, the data is properly displayed and updated in the application, so maybe we should not bother...
