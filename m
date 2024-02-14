From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Wed, 14 Feb 2024 07:34:16 +0000
Message-ID: <254942.c1943220097@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1943220097
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ can you resume this work? I would go with removing the `defaultPackages`, adding `nano` through `nixos-generate-config` and warn about the change in the release notes.
