From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Thu, 16 Oct 2025 22:23:56 +0000
Message-ID: <190314.c3413093287@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-3413093287
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 yes and i tested setting it globally to `QT_QPA_PLATFORM="wayland;xcb"`  and it didn't work
unless it's in the FHS env of the Packet Tracer nix expression it won't work on a wayland session in my experimentation
