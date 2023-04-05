From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Wed, 05 Apr 2023 15:29:12 +0000
Message-ID: <222617.c1497685249@nixpkgs.nixlore.dev>
In-Reply-To: <222617@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#issuecomment-1497685249
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether ttyS includes ttyUSB though.

**EDIT**: Seems like it doesn't. So both `char-ttyS` and `char-ttyUSB` are now in the default list of allowed devices. Tested and ready from my side.
