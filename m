From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] libreoffice: add update script and 7.2.5 -> 7.3.3 take two
Date: Tue, 31 May 2022 20:52:39 +0000
Message-ID: <175160.c1142629531@nixpkgs.nixlore.dev>
In-Reply-To: <175160@nixpkgs.nixlore.dev>
References: <175160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175160#issuecomment-1142629531
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure it is optimal to separate update.nix and update-utils.nix but whatever, this construction has a clear maintainer…

As long as all the magic is in the runtime, any working update script beats no update script (and I am realistic enough to expect it will be mostly run by its author anyway, however it is written)
