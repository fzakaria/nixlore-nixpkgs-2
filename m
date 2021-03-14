From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: options-docbook fails because of nextcloud18
Date: Sun, 14 Mar 2021 11:08:49 +0000
Message-ID: <116159.c798887978@nixpkgs.nixlore.dev>
In-Reply-To: <116159@nixpkgs.nixlore.dev>
References: <116159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116159#issuecomment-798887978
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to figure it out, but the problem was due to an inconsistent pinning of nixpkgs/ nixos modules in my configuration. This caused nextcloud18 being used for the documentation while it was already gone. 

Sorry for the confusion!
