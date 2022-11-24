From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocm-related: 5.3.1 -> 5.3.3 & misc changes
Date: Thu, 24 Nov 2022 03:09:53 +0000
Message-ID: <202373.c1325894002@nixpkgs.nixlore.dev>
In-Reply-To: <202373@nixpkgs.nixlore.dev>
References: <202373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202373#issuecomment-1325894002
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using ``finalAttrs`` for ``tensile``  because it doesn't work when used as an optional ``null`` for another derivation input.
