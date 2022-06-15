From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/preloadLibraries: init
Date: Wed, 15 Jun 2022 19:50:46 +0000
Message-ID: <177788.c1156861597@nixpkgs.nixlore.dev>
In-Reply-To: <177788@nixpkgs.nixlore.dev>
References: <177788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177788#issuecomment-1156861597
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ld.so.preload has caused problems in the past https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-723638972 because an older version can be present at bootup and make switch-to-configuration crash before it has had a chance to update this file to a compatible version of the to-be-booted generation.
