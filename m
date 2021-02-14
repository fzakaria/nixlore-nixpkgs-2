From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sun, 14 Feb 2021 14:23:25 +0000
Message-ID: <110784.c778784927@nixpkgs.nixlore.dev>
In-Reply-To: <110784@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#issuecomment-778784927
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Probably too early for this PR, but long term, It'd probably be worth a shot to switch this from yet another bash script to using afterburn, as suggested in https://github.com/NixOS/nixpkgs/pull/110784#discussion_r565494675. The package has been merged in https://github.com/NixOS/nixpkgs/pull/68680, 

There's a `afterburn-sshkeys@`, which takes care of provisioning the authorized keys (didn't test it though). The logic for the host keys still seems to be missing.
