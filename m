From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 07 Jun 2024 06:36:07 +0000
Message-ID: <225743.c2154185767@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2154185767
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keeakita My branch with the specific setup which tries to mimic your configuration is here: https://github.com/guibou/nixos_config/compare/main...camera_tobias_bora

It contains the content of the file from https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1984955853 as well as specific changes in order to get the same kernel and same nixos version as you have.

The result is a "black" camera in firefox or chrome.

*edit*: I have this feeling that I'm super close to completion, but that I'm missing something obvious. Setting in bios looks like correct (e.g. camera is enabled), I don't have secure boot. I'm using X (are you using X or wayland?). I'm also using pipewire.
