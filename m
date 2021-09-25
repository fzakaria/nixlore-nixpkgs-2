From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-functions-core-tools unable to interface with azure
Date: Sat, 25 Sep 2021 07:05:01 +0000
Message-ID: <139102.c927023065@nixpkgs.nixlore.dev>
In-Reply-To: <139102@nixpkgs.nixlore.dev>
References: <139102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139102#issuecomment-927023065
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's indeed the same error.
I wasn't aware of `CLI_DEBUG`.

I can think of 2 things, either:
- it's trying to look up the token from the file `~/.azure/accessTokens.json` and fails (might there be some sandbox active?)
- OR it's trying to call the azure cli, but expects it at a static location such as `/usr/bin/az`.

I will also try and look into it, perhaps tomorrow.
Cheers
