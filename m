From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.57.1 -> 0.59.1
Date: Mon, 30 Aug 2021 12:36:00 +0000
Message-ID: <136172.r741597332@nixpkgs.nixlore.dev>
In-Reply-To: <136172@nixpkgs.nixlore.dev>
References: <136172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136172#pullrequestreview-741597332
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay:

- https://mesonbuild.com/Release-notes-for-0-58-0.html
- https://mesonbuild.com/Release-notes-for-0-59-0.html

but this will likely break systemd and maybe other packages, see https://github.com/NixOS/nixpkgs/pull/124806
