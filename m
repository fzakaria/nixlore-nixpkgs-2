From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: always substitute environment variables in config
Date: Mon, 14 Mar 2022 12:39:55 +0000
Message-ID: <164096.c1066738645@nixpkgs.nixlore.dev>
In-Reply-To: <164096@nixpkgs.nixlore.dev>
References: <164096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164096#issuecomment-1066738645
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mjlbach and @dotlambda , I think you may be interested in this patch after reading #123753. To be clear, the value of `CREDENTIALS_DIRECTORY` is available in `ExecStartPre`, which is needed by this patch.

cc @tim-tx as you recently contributed to this module
