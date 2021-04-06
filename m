From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Tue, 06 Apr 2021 06:08:44 +0000
Message-ID: <118583.c813850421@nixpkgs.nixlore.dev>
In-Reply-To: <118583@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#issuecomment-813850421
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 Thank you for bringing this up, I was wondering if this could interfere with `userControlled` somehow.
I'll revert this change but I still would like to link the configuration somewhere: it happens quite often that I need to look at it  and have to:
1. systemctl cat wpa_supplicant
2. open the the ExecStart script
3. find the `-c /nix/store/....` argument
4. finally open the config file
