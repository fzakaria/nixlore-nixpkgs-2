From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move autoconf, automake to nativeBuildInputs
Date: Thu, 31 Mar 2022 07:32:06 +0000
Message-ID: <166508.c1084201615@nixpkgs.nixlore.dev>
In-Reply-To: <166508@nixpkgs.nixlore.dev>
References: <166508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166508#issuecomment-1084201615
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be an idea to set `strictDeps = true;` directly on those expressions so they won't regress again.
