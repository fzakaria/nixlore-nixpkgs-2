From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 20 May 2025 11:09:05 +0000
Message-ID: <225743.c2893941431@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2893941431
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure reports with occurrences of the following error in dmesg could be related to the upstream issue below:
`GPIO type 0x12 unknown; the sensor may not work`

This is the upstream issue:
https://github.com/intel/ipu6-drivers/issues/281

There are three reports (including my own) with this message.
I've just updated to 24.05 beta and the behavior remains the same.

These are the related reports: 
https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2665308258
https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2742997072
https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2753566379
