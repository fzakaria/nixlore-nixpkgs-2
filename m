From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Patch out default boost search paths
Date: Sat, 17 Oct 2020 17:43:57 +0000
Message-ID: <100850.c711055549@nixpkgs.nixlore.dev>
In-Reply-To: <100850@nixpkgs.nixlore.dev>
References: <100850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100850#issuecomment-711055549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would not this path still be picked up https://github.com/mensinda/meson/blob/66d3747efef9343ce2d98d24fe9be47c2432a941/mesonbuild/dependencies/boost.py#L690? Or is the Nixpkgs’s compiler returning nothing?

Also this should go to staging.
