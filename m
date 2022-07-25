From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kics: init at 1.5.12
Date: Mon, 25 Jul 2022 16:02:30 +0000
Message-ID: <182841.c1194287343@nixpkgs.nixlore.dev>
In-Reply-To: <182841@nixpkgs.nixlore.dev>
References: <182841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182841#issuecomment-1194287343
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It need `go_1_18 +` for building.
Locally im doing: `overlays = [ (self: super: { go_1_17 = super.go_1_18; }) ];`
Don't how to specify this in `buildGoModule` :(~~
