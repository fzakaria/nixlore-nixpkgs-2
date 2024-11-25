From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Mon, 25 Nov 2024 21:31:36 +0000
Message-ID: <260754.c2499078457@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2499078457
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, the whole platform is a nightmare, truly can understand the decision this time not to maintain for the RPI5.
>
> [This](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1936211154) comment also mentions the apparently necessary step to make sure the esp flag were to be set on the FAT32 partition, but i guess, that's depends on the different partitioning tools used.
>
> Furthermore, trying to disable the "force_turbo" option from the config.txt (perhaps an issue with your specific chip?). But that last one kind of illustrates the kind of perplexity of facing atm.
>
> Also, i believe there is a newer stepping of the SoC getting produced, but i think it's only the 2GB version as of now.

Yeah between being sick and this nightmare I finally got it to work today, unfortunately I was also plagued by webkitgtk cache-misses. Finally got it to work with [this](https://git.christophhollizeck.dev/Daholli/nixos-config/pulls/10/files#diff-17a95fc4674a4945f5611622072f48d68eb24433), sadly not uefi, but at least I got the raspberry-pi-nix flake properly integrated into my existing config.

@sydneymeyer thanks a lot for all your effort in trying to help me figure this out <3
