From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Mon, 23 Aug 2021 03:12:38 +0000
Message-ID: <118583.c903409179@nixpkgs.nixlore.dev>
In-Reply-To: <118583@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#issuecomment-903409179
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've figured out why: my wireless network uses WPA3-SAE for authentication and the `authProtocols` introduced in this PR does not contain WPA3-SAE (by default) and thus broke my wireless networking. I feel like the end-user should be notified when a breaking change like this one is made, especially when it's made to a widely used module like `networking/wireless` @rnhmjoj
