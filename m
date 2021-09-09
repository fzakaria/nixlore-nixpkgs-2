From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 11:13:09 +0000
Message-ID: <137124.c915992025@nixpkgs.nixlore.dev>
In-Reply-To: <137124@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#issuecomment-915992025
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zakame I thought about making that a sub as well but it a) modifies global state and b) would need some way to dynamically decide on the variable to write into which feels more messy to me
