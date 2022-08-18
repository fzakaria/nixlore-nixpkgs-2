From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: remove unused null checks
Date: Thu, 18 Aug 2022 21:13:04 +0000
Message-ID: <175406.c1219969529@nixpkgs.nixlore.dev>
In-Reply-To: <175406@nixpkgs.nixlore.dev>
References: <175406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175406#issuecomment-1219969529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If people want to disable features they can use the with* flags. All packages must exist because there is no ``? null`` and overwriting some packages to null is not supported and you are on your own.
