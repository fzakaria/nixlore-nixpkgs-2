From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sat, 24 Dec 2022 12:20:20 +0000
Message-ID: <207552.c1364521656@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1364521656
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the firmware bits, but we also need newer Mesa. 22.3 is in staging now which should be usable with RDNA3, but I wouldn't expect a good experience until 23.x early next year.
