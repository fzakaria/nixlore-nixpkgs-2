From: "lagunoff" <lagunoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with RDRAND on AMD Ryzen
Date: Sun, 03 Jul 2022 14:03:51 +0000
Message-ID: <152270.c1173096509@nixpkgs.nixlore.dev>
In-Reply-To: <152270@nixpkgs.nixlore.dev>
References: <152270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152270#issuecomment-1173096509
X-GitHub-Login: lagunoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was finally able to resolve the issue, updating BIOS version for my motherboard helped, apparently newer nixpkgs use some unsupported by the old BIOS features. All I had to do is to go official asrock website https://www.asrock.com/mb/AMD/X570%20Pro4/#BIOS download the new BIOS and install via flash drive, they have instructions how to do that.
