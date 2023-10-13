From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papermc: 1.20.1.83 -> 1.20.2.223
Date: Fri, 13 Oct 2023 12:17:57 +0000
Message-ID: <256981.c1761422119@nixpkgs.nixlore.dev>
In-Reply-To: <256981@nixpkgs.nixlore.dev>
References: <256981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256981#issuecomment-1761422119
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`runCommandLocal` maps to `stdenvNoCC.mkDerivation` with a few flags so that's just un-abstracting a builder

But I get what you're saying I'll push changes tonight
