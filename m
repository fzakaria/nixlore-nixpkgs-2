From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Wed, 05 Jul 2023 14:23:46 +0000
Message-ID: <121636.c1621868026@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1621868026
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this without binding with clevis to see if I could still recover with the passphrase if the TPM doesn't unlock. What seems to happen is that I get prompted to enter the password, afterwords the output shows "success", then the bash command runs in an infinite loop, stopping the boot process. There must be a better way. Any ideas? @nothingmuch
