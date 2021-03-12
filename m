From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.4pre20201205_a5d85d0 -> 2.4pre20210308_1c0e3e4
Date: Fri, 12 Mar 2021 05:34:47 +0000
Message-ID: <114786.c797246927@nixpkgs.nixlore.dev>
In-Reply-To: <114786@nixpkgs.nixlore.dev>
References: <114786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114786#issuecomment-797246927
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I should create an issue for this. This PR broke nixUnstable on aarch64-linux, because it adds libcpuid as a dependency which only supports x86.
