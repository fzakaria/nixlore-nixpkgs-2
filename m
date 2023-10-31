From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel AX210 family (Framework Laptop wifi) regression between kernel 6.4.15 and 6.5.1
Date: Tue, 31 Oct 2023 14:36:40 +0000
Message-ID: <255288.c1787348247@nixpkgs.nixlore.dev>
In-Reply-To: <255288@nixpkgs.nixlore.dev>
References: <255288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255288#issuecomment-1787348247
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a temporary solution for the latest kernel:
Pin `linux-firmware` to an older version. In my case i have it from my stable 23.05 overlay.

I do have `enableRedistributableFirmware` enabled.
