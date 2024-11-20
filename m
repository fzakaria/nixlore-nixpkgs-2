From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 20 Nov 2024 00:22:30 +0000
Message-ID: <260754.c2487034542@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2487034542
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, the whole platform is a nightmare, truly can understand the decision this time not to maintain for the RPI5.

[This](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1936211154) comment also mentions the apparently necessary step to make sure the esp flag were to be set on the FAT32 partition, but i guess, that's depends on the different partitioning tools used. 

Furthermore, trying to disable the "force_turbo" option from the config.txt (perhaps an issue with your specific chip?). But that last one kind of illustrates the kind of perplexity of facing atm.  

Also, i believe there is a newer stepping of the SoC getting produced, but i think it's only the 2GB version as of now.
