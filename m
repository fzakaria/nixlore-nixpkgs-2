From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow disabling of TPM related kernel modules in stage 1 systemd.
Date: Sat, 24 Jun 2023 23:33:41 +0000
Message-ID: <239532.c1605775912@nixpkgs.nixlore.dev>
In-Reply-To: <239532@nixpkgs.nixlore.dev>
References: <239532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239532#issuecomment-1605775912
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a better story for TPM2 stuff in general. I wrote some code a couple of months ago to test the impact on the size of initrd under a variety of parameters, and including TPM2 code added *3M*: https://gist.github.com/ElvishJerricco/ca36d26fd30b78b211aea10604b9885e

Frankly, I have no idea what we should do about this. @lilyinstarlight was the last person I discussed it with, so I'd be interested to hear her opinion on the matter.
