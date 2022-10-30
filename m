From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create reproducible .fmt files
Date: Sun, 30 Oct 2022 17:23:14 +0000
Message-ID: <196435.c1296307781@nixpkgs.nixlore.dev>
In-Reply-To: <196435@nixpkgs.nixlore.dev>
References: <196435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196435#issuecomment-1296307781
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR broke `scheme-minimal`: https://hydra.nixos.org/build/196758219 /cc PR #198236

Ouch, sorry about that. I can reproduce, though it's not obvious to me yet how this change would cause that problem. I'll dig in further, but possibly I won't get to it properly before Tuesday. If that holds up other things then feel free to revert I guess :(
