From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 13:59:55 +0000
Message-ID: <258571.c1743072210@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1743072210
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the logic for the specialisations case:

@ofborg build nixos-rebuild

@ofborg test installer misc nixos-rebuild-specialisations
