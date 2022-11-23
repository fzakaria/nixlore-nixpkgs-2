From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Wed, 23 Nov 2022 11:28:49 +0000
Message-ID: <202265.c1324910522@nixpkgs.nixlore.dev>
In-Reply-To: <202265@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#issuecomment-1324910522
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, testing some variety of configuration (with/without DXVK or Steam Runtime, and Wine-GE), it seems things work (tested installing and running Ubisoft Connect, the store is broken only with Steam Runtime + DXVK).
Steam Runtime also logs a lot... maybe it would be better to disable the checkbox from the settings?
```
run.sh[119]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
wine: Using setpriority to control niceness in the [-10,10] range
002c:err:wineboot:process_run_key Error running cmd L"C:\\windows\\system32\\winemenubuilder.exe -r" (2).
006c:err:ntoskrnl:ZwLoadDriver failed to create driver L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\wineusb": c0000142
00f8:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
```

Other than that, only the vkBasalt problems are left to tackle.
