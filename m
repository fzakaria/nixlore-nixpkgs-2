From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 16:24:35 +0000
Message-ID: <257525.c1777592858@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1777592858
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so all test are now passing. What is covered by the tests is: 
- unlocking of `zfs`, `bcachefs` or `luks` devices in both scripted and systemd stage 1 initrd with TPM2 and tang server
- fallback to interactive unlocking in case of failure for all these cases

I think this gives us enough guarantees to go forward.
