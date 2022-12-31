From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaderc: 2021.0 -> 2022.4
Date: Sat, 31 Dec 2022 23:44:03 +0000
Message-ID: <206756.c1368294778@nixpkgs.nixlore.dev>
In-Reply-To: <206756@nixpkgs.nixlore.dev>
References: <206756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206756#issuecomment-1368294778
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. This was due to the packaged libplacebo version being incomptaible with the glslang version bundled by shaderc, which shadows the nixpkgs glslang. Fixed by removing the redundant dependency on nixpkgs glslang.
