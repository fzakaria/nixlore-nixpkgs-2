From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on google-compute-engine 20190124 => 20200113.0: all binaries are lost
Date: Wed, 01 Dec 2021 14:01:34 +0000
Message-ID: <148127.c983669033@nixpkgs.nixlore.dev>
In-Reply-To: <148127@nixpkgs.nixlore.dev>
References: <148127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148127#issuecomment-983669033
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin Can you show the error(s) you're getting? I just created a NixOS VM on GCP using Pulumi, based on NixOS/nixpkgs@https://github.com/NixOS/nixpkgs/commit/0943a5c5a089761ea06ecf95e56bab8ce84e35f3 and had no problem SSH-ing into it through an IAP tunnel and poking around.
