From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite-shell: rename to gnomeExtensions.unite
Date: Sun, 24 Jan 2021 23:03:18 +0000
Message-ID: <109880.c766455467@nixpkgs.nixlore.dev>
In-Reply-To: <109880@nixpkgs.nixlore.dev>
References: <109880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109880#issuecomment-766455467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, more accurately, there's an assertion that top-level attrs aren't being shadowed. For nested attrs, it means they will always fail as they all exist on a top-level attr.
