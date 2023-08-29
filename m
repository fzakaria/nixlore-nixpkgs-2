From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm_crb: probe of MSFT0101:00 failed with error 378
Date: Tue, 29 Aug 2023 08:23:22 +0000
Message-ID: <250166.c1696990168@nixpkgs.nixlore.dev>
In-Reply-To: <250166@nixpkgs.nixlore.dev>
References: <250166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250166#issuecomment-1696990168
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asrock z370 with i5-8600K

The issue prevented me booting my Windows 11 VM (running as close to the "metal" as possible with GPU Passthrough) after updating to 23.05 (and emulated TPM doesn't work ootb).

I had to manually apply the above referenced PR to my kernel last night after spending a number of hours tracking down the source of the problem (single-GPU passthrough makes this a bit difficult). After an hour or so compilation it was resolved. 
I'm sure there are others out there with issues that haven't identified what is causing it.
