From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 28 Nov 2022 21:44:35 +0000
Message-ID: <201081.c1329797359@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#issuecomment-1329797359
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Modifications are great. Didnt know some of thi techniques you use for the replacement in files. 
Didnt know that we shall use the original service file instead of recreating it through nix commands. 

Shall we split the MR in two (one for supergfxctl)? 

Can you also tell me if supergfxctl always reports the gpu as suspended? On my machine it is unable to differentiate the gpu with the HDMI/DP controller and report an incorrect status.
