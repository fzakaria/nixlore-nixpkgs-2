From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 13:14:48 +0000
Message-ID: <122439.c836685226@nixpkgs.nixlore.dev>
In-Reply-To: <122439@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#issuecomment-836685226
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry you may still want to use `removeSuffix ".onion" v.onion + ".onion"` or remove the `?` in `(\\.onion)?`
