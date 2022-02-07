From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Update Broke EasyEffects
Date: Mon, 07 Feb 2022 16:56:54 +0000
Message-ID: <158476.c1031693105@nixpkgs.nixlore.dev>
In-Reply-To: <158476@nixpkgs.nixlore.dev>
References: <158476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158476#issuecomment-1031693105
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need `programs.dconf.enable = true;` for EasyEffects to work.
