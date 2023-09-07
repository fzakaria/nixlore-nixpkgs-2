From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error probing device: no available RSP devices found
Date: Thu, 07 Sep 2023 22:50:34 +0000
Message-ID: <253916.c1710858503@nixpkgs.nixlore.dev>
In-Reply-To: <253916@nixpkgs.nixlore.dev>
References: <253916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253916#issuecomment-1710858503
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue can be fixed by adding the following line to the system configuration:

```
boot.blacklistedKernelModules = [ "sdr_msi3101" "msi001" "msi2500" ];
```
