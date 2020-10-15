From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 15 Oct 2020 14:11:23 +0000
Message-ID: <95542.c709352813@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-709352813
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse 

> I just pushed code that keeps `tools` and `stdarch` in rustcSrc then uses rustcSrc for the sysroot, increasing the size of the rustcSrc derivation output from 13 MB to 32 MB. Is this acceptable?

I think that's fine, but it is what caused the mass rebuild. Maybe just put the new behavior a flag for now and override just for your case so we can send this to master? (I'm thinking do that, and then after a follow-up PR to staging that does multiple outputs or something.)

@Kloenk I think it's that rustSrc thing that you want.
