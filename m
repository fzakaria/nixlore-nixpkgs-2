From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: improve samples
Date: Mon, 10 Jan 2022 01:23:25 +0000
Message-ID: <153237.c1008474775@nixpkgs.nixlore.dev>
In-Reply-To: <153237@nixpkgs.nixlore.dev>
References: <153237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153237#issuecomment-1008474775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to this PR with the new systemd version from [here](https://github.com/NixOS/nixpkgs/pull/150491), aesmd fails with: 

Jan 10 02:18:33 turingmachine systemd[75093]: aesmd.service: Failed to set up mount namespacing: File exists
Jan 10 02:18:33 turingmachine systemd[75093]: aesmd.service: Failed at step NAMESPACE spawning /nix/store/n6mxmq4cc5apw9az1cz6qmidf7w4nj93-copy-aesmd-data-files.sh: File exists
