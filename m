From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Sat, 07 May 2022 11:46:41 +0000
Message-ID: <166452.c1120195453@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1120195453
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah teach me to assume something not tested for 24 days would stay the same.

Guessing one of the existing dependencies now pulls in `librsvg` itself. This is why we should use explicit "enable" flags when we can identify them.
