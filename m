From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:59:50 +0000
Message-ID: <221075.c1467090913@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1467090913
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm questioning myself now. Should the ownership of ReGreet's logs respect the user that `regreet` was started as, or should it respect the user `greeter` which always exists?

<https://github.com/NixOS/nixpkgs/blob/9e91539bb454af74b2e8f012e1aae08cb8abd9ff/nixos/modules/services/display-managers/greetd.nix#L104>

I'm guessing that no matter who runs `regreet`, the human would probably expect the logs to be readable by those of the `greeter` group. Perhaps this would mean that different user/group would be appropriate?
