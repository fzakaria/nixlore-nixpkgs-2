From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix support for abrmd
Date: Tue, 10 Aug 2021 17:02:31 +0000
Message-ID: <133395.c896155327@nixpkgs.nixlore.dev>
In-Reply-To: <133395@nixpkgs.nixlore.dev>
References: <133395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133395#issuecomment-896155327
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note, that does not fix abrmd usage for tpm2-pytss ... but I have no idea how to fix this one for now. I'd prefer to move forward with this implementation for now as it fixes most usages, and if we find a better approach later.

A workaround for tpm2-pytss is just to provide tpm2-abrmd around the dependencies of the consumer of tpm2-pytss, but it's not ideal.
