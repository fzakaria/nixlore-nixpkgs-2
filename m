From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable: unable to boot since 2021-05-14
Date: Thu, 27 May 2021 09:01:48 +0000
Message-ID: <124489.c849465888@nixpkgs.nixlore.dev>
In-Reply-To: <124489@nixpkgs.nixlore.dev>
References: <124489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124489#issuecomment-849465888
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try with:

```
boot.kernelPackages = pkgs.linuxPackages_latest;
```
