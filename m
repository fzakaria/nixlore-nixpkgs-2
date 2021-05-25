From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.pywemo: disable failing test
Date: Tue, 25 May 2021 18:57:07 +0000
Message-ID: <124395.c848179798@nixpkgs.nixlore.dev>
In-Reply-To: <124395@nixpkgs.nixlore.dev>
References: <124395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124395#issuecomment-848179798
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds on `staging-next-21.05`, where the libxml2 patch was applied

```
[11:56:41] jon@nixos ~/projects/nixpkgs (staging-next-21.05)
$ nix-build -A python3Packages.pywemo
/nix/store/v3c8dy23556p8d5mx503sk6gwmy2zahk-python3.8-pywemo-0.6.4
[11:56:44] jon@nixos ~/projects/nixpkgs (staging-next-21.05)
```
