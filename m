From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20220127 -> pre20220207
Date: Mon, 14 Feb 2022 01:31:18 +0000
Message-ID: <158455.c1038532832@nixpkgs.nixlore.dev>
In-Reply-To: <158455@nixpkgs.nixlore.dev>
References: <158455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158455#issuecomment-1038532832
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did figure out a patch: https://github.com/NickCao/nixpkgs/commit/a89e6083b2a32c2527965457e038acf5158279ff , and have being running with it on my hydra for days without problems, still need someone familiar with hydra-eval-jobs to review it. Pinning nix to nixVersions.stable is not a viable fix as restricted evaluation is broken on nix 2.6.0.
