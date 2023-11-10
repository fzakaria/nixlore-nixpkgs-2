From: "RaySlash" <RaySlash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-tmff2: init at v0.81
Date: Fri, 10 Nov 2023 07:40:32 +0000
Message-ID: <257386.c1805240721@nixpkgs.nixlore.dev>
In-Reply-To: <257386@nixpkgs.nixlore.dev>
References: <257386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257386#issuecomment-1805240721
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

- The comment above `fetchSubmodules`[[hid-tmff2/default.nix#L12]](https://github.com/RaySlash/nixpkgs/blob/0fdce2de590b9bbf6bf079e5c76998f296dea7a2/pkgs/os-specific/linux/hid-tmff2/default.nix#L12) have been updated to reflect on `hid-tminit`
- The driver version is now updated as the maintainer agreed on a versioning system as well. The version is updated to currently `v0.81` as per it reflects [here](https://github.com/Kimplul/hid-tmff2/blob/ca168637fbfb085ebc9ade0c47fa0653dac5d25b/dkms/dkms-install.sh#L12).

Sorry for the force-pushes. I had messed up previously with merging from master which is now resolved. Let me know if you would like to see this as a new PR in case this doesn't meet the requirements.
