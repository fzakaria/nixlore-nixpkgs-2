From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.scp: 0.13.6 -> 0.14.0
Date: Thu, 09 Sep 2021 21:03:20 +0000
Message-ID: <137119.c916434478@nixpkgs.nixlore.dev>
In-Reply-To: <137119@nixpkgs.nixlore.dev>
References: <137119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137119#issuecomment-916434478
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/dd9acwd7g8dgazy4jb35wxk7786130na-python3.9-azure-cli-2.26.1.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: azure-mgmt-hdinsight~=8.0.0 in /nix/store/0j386vchjivqh57jdfmivryrhcialqmm-python3.9-azure-mgmt-hdinsight-8.0.0/lib/python3.9/site-packages (from azure-cli==2.26.1) (8.0.0)
  Requirement already satisfied: azure-graphrbac~=0.60.0 in /nix/store/3asp89zc5mxsgmnkdb802i63r12rzb16-python3.9-azure-graphrbac-0.61.1/lib/python3.9/site-packages (from azure-cli==2.26.1) (0.60.0)
  Requirement already satisfied: azure-mgmt-consumption~=2.0 in /nix/store/23sv2w5gjyxbbq4yvpicyldyxryvj5pl-python3.9-azure-mgmt-consumption-8.0.0/lib/python3.9/site-packages (from azure-cli==2.26.1) (2.0.0)
  Requirement already satisfied: azure-synapse-accesscontrol~=0.5.0 in /nix/store/v6fscmgdihnaldha84y0s1f2pprf7507-python3.9-azure-synapse-accesscontrol-0.7.0/lib/python3.9/site-packages (from azure-cli==2.26.1) (0.5.0)
  Requirement already satisfied: azure-mgmt-authorization~=0.61.0 in /nix/store/lhx5ad4nyxiyw9pi9p9mnzvm3hfhj60z-python3.9-azure-mgmt-authorization-1.0.0/lib/python3.9/site-packages (from azure-cli==2.26.1) (0.61.0)
  Requirement already satisfied: azure-mgmt-sql~=0.29.0 in /nix/store/ml7hi152bnccqbbzddnwgrgzipxndpap-python3.9-azure-mgmt-sql-3.0.1/lib/python3.9/site-packages (from azure-cli==2.26.1) (0.29.0)
  Requirement already satisfied: azure-batch~=10.0.0 in /nix/store/jsdg5mww92pzvmjspa8wm0ixkm0kzdn8-python3.9-azure-batch-11.0.0/lib/python3.9/site-packages (from azure-cli==2.26.1) (10.0.0)
  Requirement already satisfied: azure-mgmt-trafficmanager~=0.51.0 in /nix/store/f2ppjk1mmqq3qblmf5slzkh8dhcvs60b-python3.9-azure-mgmt-trafficmanager-0.51.0/lib/python3.9/site-packages (from azure-cli==2.26.1) (0.51.0)
  ERROR: Could not find a version that satisfies the requirement scp~=0.13.2 (from azure-cli) (from versions: none)
  ERROR: No matching distribution found for scp~=0.13.2
```
