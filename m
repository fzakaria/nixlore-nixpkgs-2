From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegraf: unable to run any inputs that `use_sudo = true`
Date: Sun, 26 Nov 2023 19:25:17 +0000
Message-ID: <216702.c1826874932@nixpkgs.nixlore.dev>
In-Reply-To: <216702@nixpkgs.nixlore.dev>
References: <216702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216702#issuecomment-1826874932
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using a capability wrapper instead of sudo for smart: https://github.com/nix-community/srvos/blob/396f6d3fa41a594b7ea02fa0d34f0c6975983e6e/nixos/mixins/telegraf.nix#L146
