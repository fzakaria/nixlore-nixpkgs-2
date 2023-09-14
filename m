From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Thu, 14 Sep 2023 20:23:41 +0000
Message-ID: <254942.c1720093613@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1720093613
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nano is imho a good idea to have available in NixOS by default, it's small and easy to use. I'm guessing not having an editor can be hard to recover from on NixOS installations if you forget to include one in your configuration.

True, but I think it would be more appropriate to add it in the default configuration produced by `nixos-generate-config`, not here.
