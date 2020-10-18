From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sun, 18 Oct 2020 00:31:26 +0000
Message-ID: <100871.r511023237@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#pullrequestreview-511023237
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for writing this service. `ipfs` seems to be a hot topic lately, so I'm sure this service will be appreciated 👍 

I hope you find my suggestion helpful. Please don't hesitate to ask if anything I have written isn't clear. I'm addition to my comments I have a few questions:
- Do you know if upstream provides a `systemd` unit at all?
- Have you considered any `systemd` hardening on this service?
- Are any firewall holes required for proper operation?
- Does this program take a configuration file at all?
