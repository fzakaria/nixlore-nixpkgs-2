From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.8.10 -> 1.8.12
Date: Thu, 02 Mar 2023 11:12:06 +0000
Message-ID: <218459.c1451698159@nixpkgs.nixlore.dev>
In-Reply-To: <218459@nixpkgs.nixlore.dev>
References: <218459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218459#issuecomment-1451698159
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although the tests are supposed to be skipped when the data is not available according to https://github.com/fwupd/fwupd/blob/eeeac4e9ba8a6513428b456a551bffd95d533e50/docs/device-emulation.md
>
> Not sure how relevant they are for us. Will defer to you.

@jtojnar the tests seem to download the missing data from the fwupd site, which is why they fail to run in the nix sandbox. I don't think it's worth it to create FODs to prefetch them.
