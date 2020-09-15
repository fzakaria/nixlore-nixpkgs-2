From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: replace docker shim with CRI-O
Date: Tue, 15 Sep 2020 15:22:16 +0000
Message-ID: <96084.c692789181@nixpkgs.nixlore.dev>
In-Reply-To: <96084@nixpkgs.nixlore.dev>
References: <96084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96084#issuecomment-692789181
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that we would have to change the CRI-O `network_dir` config to point to the new flannel config if flannel should be used. @zowoq do you have any idea how to do that properly? I can add the `networkDir` option to CRI-O in a different PR.
