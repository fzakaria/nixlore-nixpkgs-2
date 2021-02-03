From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Wed, 03 Feb 2021 13:53:14 +0000
Message-ID: <94032.c772522020@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-772522020
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with the latest DaVinci Resolve 16, and there is still the `curl` issue. Now that DR 17 is out I don't think it will be patched. As for DR 17, the `bsdtar` trick on the installer doesn't work anymore, and I've been unable to run the installer:
```
execv error: No such file or directory
```
