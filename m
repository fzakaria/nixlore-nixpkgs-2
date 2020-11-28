From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.3.0
Date: Sat, 28 Nov 2020 18:22:28 +0000
Message-ID: <102466.c735272685@nixpkgs.nixlore.dev>
In-Reply-To: <102466@nixpkgs.nixlore.dev>
References: <102466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102466#issuecomment-735272685
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `2.2.0` to `2.3.0`, they change the way they install `requests` to enable `socks`, using `requests[socks]` instead of `requests`, and not `pysocks`... Could it be related? :thinking: I haven't found the proper way of doing the same using the nix definition for `requests` package.
