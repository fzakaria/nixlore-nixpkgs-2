From: "Naim-Bijapure" <Naim-Bijapure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker run --add-host=NAME:host-gateway does not work
Date: Mon, 11 Sep 2023 07:50:25 +0000
Message-ID: <211124.c1713351844@nixpkgs.nixlore.dev>
In-Reply-To: <211124@nixpkgs.nixlore.dev>
References: <211124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211124#issuecomment-1713351844
X-GitHub-Login: Naim-Bijapure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have faced this issue. 
this is a firewall-related issue. if anyone facing this issue you can disable the firewall. 
networking.firewall.enable = false; ( not a good practice :) )
