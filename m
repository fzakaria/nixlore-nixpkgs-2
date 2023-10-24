From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 03:50:08 +0000
Message-ID: <231951.c1776494908@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1776494908
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 So here I go again, I would appreciate a pre-ack on the trajectory:

- [x] Validate this system example or find a way to do without it (failed attempt at amjoseph idea is provided at the end, I cannot get clang to compile with it.)
- [x] Validate the idea of semi-wrapping the tool for `PATH`
- [x] Validate the idea of exporting the final stub inside the NixOS module and cross-compile it the way it sets up
- [x] Validate the stub expression for auditable + hardening disablement: I can do more parsing to disable stuff automatically if needed
