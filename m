From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot entries broken, ignoring generation 'None'
Date: Sun, 27 Feb 2022 11:01:05 +0000
Message-ID: <159623.c1053498937@nixpkgs.nixlore.dev>
In-Reply-To: <159623@nixpkgs.nixlore.dev>
References: <159623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159623#issuecomment-1053498937
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to delete some system generation and rerun nixos-rebuild until it doesn't show the errors anymore.
