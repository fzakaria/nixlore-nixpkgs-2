From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.17.1 -> 2.18.0, bump python3Packages.azure* packages
Date: Thu, 28 Jan 2021 08:34:55 +0000
Message-ID: <110990.c768890127@nixpkgs.nixlore.dev>
In-Reply-To: <110990@nixpkgs.nixlore.dev>
References: <110990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110990#issuecomment-768890127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/3hmw5c01afyh87dvq558z1ish554ajzc-python3.8-azure-mgmt-cdn-10.0.0.drv' failed with exit code 1; last 10 log lines:
  adding 'azure_mgmt_cdn-10.0.0.dist-info/RECORD'
  removing build/bdist.macosx-10.6-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /private/tmp/nix-build-python3.8-azure-mgmt-cdn-10.0.0.drv-0/azure-mgmt-cdn-10.0.0/dist /private/tmp/nix-build-python3.8-azure-mgmt-cdn-10.0.0.drv-0/azure-mgmt-cdn-10.0.0
  Processing ./azure_mgmt_cdn-10.0.0-py2.py3-none-any.whl
  Requirement already satisfied: msrest>=0.5.0 in /nix/store/igi6l4g6yiz2mykibhb0wz074w0x98i9-python3.8-msrest-0.6.19/lib/python3.8/site-packages (from azure-mgmt-cdn==10.0.0) (0.6.19)
  ERROR: Could not find a version that satisfies the requirement azure-mgmt-core<2.0.0,>=1.2.0 (from azure-mgmt-cdn)
  ERROR: No matching distribution found for azure-mgmt-core<2.0.0,>=1.2.0
```
