From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix infinite timeout
Date: Tue, 06 Aug 2024 14:23:44 +0000
Message-ID: <201202.c2271425837@nixpkgs.nixlore.dev>
In-Reply-To: <201202@nixpkgs.nixlore.dev>
References: <201202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201202#issuecomment-2271425837
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried writing a NixOS test - however systemd-boot does not output anything on the serial console and OCR is not working. So we can't reliably check if the menu is being shown with `wait_for_console_text` or `wait_for_text`.
