From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Wed, 26 Jul 2023 11:33:21 +0000
Message-ID: <227957.c1651619352@nixpkgs.nixlore.dev>
In-Reply-To: <227957@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#issuecomment-1651619352
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage what's the status of this? In #243066 @dav-dap also tried to update `tensorflow` and encountered issues related to bazel dependencies of it. Any ideas?

Indeed this update is quite tricky because it needs to be done at the same time as tensorflow and I was not able to successfully build the latter.
