From: "chxp82q" <chxp82q@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Mon, 06 Feb 2023 08:54:07 +0000
Message-ID: <165188.c1418723431@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1418723431
X-GitHub-Login: chxp82q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on a Thinkpad X1 Extreme Gen 4 (Nvidia RTX 3060 -> the USB-C and HDMI display outputs are wired through that card), and can confirm that this PR works. My external display was automatically detected when plugging it in. Everything works perfectly.

For display management, I use `arandr`.
I'm using AwesomeWM on X.

To use this forked module, I copied the module to my config, imported it, and added the following:

```nix
disabledModules = [ "hardware/video/nvidia.nix" ];
```

I know its hacky, but it works.
