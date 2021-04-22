From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.52 -> 1.19.55
Date: Thu, 22 Apr 2021 00:45:17 +0000
Message-ID: <120066.c824456257@nixpkgs.nixlore.dev>
In-Reply-To: <120066@nixpkgs.nixlore.dev>
References: <120066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120066#issuecomment-824456257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awscli2 fails with
```
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./awscli-2.1.35-py2.py3-none-any.whl
Requirement already satisfied: distro<1.6.0,>=1.5.0 in /nix/store/kd59ghxmifq8fj0k80hmbns4f41fzraz-python3.8-distro-1.5.0/lib/python3.8/site-packages (from awscli==2.1.35) (1.5.0)
Requirement already satisfied: ruamel.yaml>=0.15.0 in /nix/store/4p6z5v3s8wgv41b4x60b6q6pgimw44c6-python3.8-ruamel.yaml-0.16.12/lib/python3.8/site-packages (from awscli==2.1.35) (0.16.12)
Requirement already satisfied: prompt-toolkit<3.0.0,>=2.0.0 in /nix/store/cfgb2zj1hpf21hfiad1jjvmykp255qdw-python3.8-prompt_toolkit-2.0.10/lib/python3.8/site-packages (from awscli==2.1.35) (2.0.10)
Requirement already satisfied: colorama>=0.2.5 in /nix/store/hmyyhfcrangfi8y990sfrj5pdlb15lx0-python3.8-colorama-0.4.4/lib/python3.8/site-packages (from awscli==2.1.35) (0.4.4)
Requirement already satisfied: cryptography>=3.3.2 in /nix/store/xvjl332g2ifjrzmwkl83yrxhqhjgz0ls-python3.8-cryptography-3.4.7/lib/python3.8/site-packages (from awscli==2.1.35) (3.4.7)
Requirement already satisfied: docutils>=0.10 in /nix/store/b2aq4x6ynqj0fbsx9lnh0wbc8a5hwsnc-python3.8-docutils-0.16/lib/python3.8/site-packages (from awscli==2.1.35) (0.16)
Requirement already satisfied: botocore==2.0.0dev103 in /nix/store/7hsi9bscdp71p99sbx8s2h8bzfjd8yvg-python3.8-botocore-2.0.0dev103/lib/python3.8/site-packages (from awscli==2.1.35) (2.0.0.dev103)
ERROR: Could not find a version that satisfies the requirement s3transfer<0.4.0,>=0.3.0 (from awscli)
ERROR: No matching distribution found for s3transfer<0.4.0,>=0.3.0
```
