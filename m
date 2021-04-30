From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.0.0 -> 5.1.0
Date: Fri, 30 Apr 2021 11:34:01 +0000
Message-ID: <121149.c830032685@nixpkgs.nixlore.dev>
In-Reply-To: <121149@nixpkgs.nixlore.dev>
References: <121149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121149#issuecomment-830032685
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus oh, no worries, this is only a draft for testing until the next stable release. I should've stated that I won't merge this until then.

> Why not generalize the signal-desktop derivation and produce two, one which is a stable release and the other which is the beta release and allow users to choose if they want the beta release.

Yeah, I was surprised how many changes are required to switch to the "beta channel" and might add an abstraction for that so that users could more easily try out beta releases if they want to (but I don't plan on maintaining a `signal-desktop-beta` in Nixpkgs).
