From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 22 Dec 2022 11:51:43 +0000
Message-ID: <158486.c1362749299@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1362749299
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Thank you for reaching out.

I'm planning to enable users to put the configuration into an external directory such as `/etc/apptainer`. The functionality is already implemented in a seperate branch https://github.com/ShamrockLee/nixpkgs/tree/singularity-external-config-dir , but I haven't found a way to place directory containing the default configuration with `environment.etc` (#200744).

Also, I'm wondering if we could provide the default overriden singularity / apptainer package for NixOS users (https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1308776620). Not sure if this is proper or how to do it properly.

Both of these stuff can be done in subsequent PRs, and I think this one is ready to merge.
