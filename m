From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber
Date: Sun, 19 Sep 2021 19:22:42 +0000
Message-ID: <106128.c922523346@nixpkgs.nixlore.dev>
In-Reply-To: <106128@nixpkgs.nixlore.dev>
References: <106128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106128#issuecomment-922523346
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I just migrated from pipewire-media-session to wireplumber by [writing a module](https://github.com/arcnmx/nixexprs/blob/master/modules/nixos/wireplumber.nix). It was a little complicated by the fact that the only way to configure wireplumber right now is to write lua scripts that generate the desired configuration json data (lua is used purely as a preprocessor so is kind of unnecessary, but is also the only way to pass data to it), so I had to include a nix attrs toLuaTable serializer.
