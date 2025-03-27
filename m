From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Thu, 27 Mar 2025 20:48:23 +0000
Message-ID: <101864.c2759441496@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-2759441496
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That gist is really useful, thanks! For anyone struggling to upgrade to v3.20.1, I had to add libnl and libcap_ng to nativeBuildInputs (and of course the derivation parameter attribute set).
