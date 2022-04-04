From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] element{-desktop,}: 1.10.7 -> 1.10.8
Date: Mon, 04 Apr 2022 15:45:04 +0000
Message-ID: <166352.c1087720088@nixpkgs.nixlore.dev>
In-Reply-To: <166352@nixpkgs.nixlore.dev>
References: <166352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166352#issuecomment-1087720088
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to my (ever-growing :sweat_smile:) TODO list -- I'll try to look into it when I have the time, but one symptom is that the maintainers check shows an empty list of maintainers: https://gist.github.com/GrahamcOfBorg/7ec12c9afb57b0105129e45356256786

Maybe you could see how ofborg does that and then bisect what broke it? ofborg did determine that `element-desktop` was rebuilt, so it's likely a bug in maintainers parsing (or somewhere in between): https://gist.github.com/GrahamcOfBorg/7a5feaa474d7f9776416188decdcb021
