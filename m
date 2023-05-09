From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 20:28:54 +0000
Message-ID: <230851.c1540847945@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1540847945
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to enable the use of external sysconfdir (https://github.com/NixOS/nixpkgs/compare/master...ShamrockLee:nixpkgs:singularity-external-config-dir), but have encountered issue trying to specify a directory under `/etc`with the NixOS module `environment.etc` (#200744).
