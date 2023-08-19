From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Sat, 19 Aug 2023 15:17:40 +0000
Message-ID: <249502.c1685026630@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#issuecomment-1685026630
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of the last update:

- Switched to suggested configuration schema
- I've switched to using an external python script that is utilizing influxdb-client and applies the desired state which is passed via json.
- For now, I've removed provisioning of remotes and replications from the scope of this PR, because it will require more work (the library has the capability but doesn't contain all required classes to do so easily). Maybe for a future PR.
- Added extensive testing
- Shortly mention this change in the release notes
- Rebased on master
