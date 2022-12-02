From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Fri, 02 Dec 2022 00:03:06 +0000
Message-ID: <93436.c1334597516@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#issuecomment-1334597516
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made a simple attempt to migrate builder.sh into default.nix. Builds fine, although I haven't tested the vivado binary since I'm running into [this](https://github.com/NixOS/nixpkgs/issues/170897) at the moment.

Do you know which glibc is needed and can you attempt a explicit LD_PRELOAD?
