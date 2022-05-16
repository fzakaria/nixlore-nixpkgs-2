From: "aserowy" <aserowy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge
Date: Mon, 16 May 2022 10:18:31 +0000
Message-ID: <145318.c1127488643@nixpkgs.nixlore.dev>
In-Reply-To: <145318@nixpkgs.nixlore.dev>
References: <145318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145318#issuecomment-1127488643
X-GitHub-Login: aserowy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heho,

using this issue (to not open a new one):
I switched from x11 to wayland (again :)) and built edge on my own. I stumbled over this package, changed my config and tried to start edge with ozone to target wayland, but all wayland specific libs are missing.
Are you planing to introduce those as well?

Kind regards
Alexander

edit:
just in case, in the following 'my' build script (reference as comment)
https://github.com/aserowy/dots/blob/10a3ab56e6cbebe6ff567d0deeb66db522aec066/pkgs/edge/default.nix

edit2:
current behavior, when running in console

```terminal
microsoft-edge --ozone-platform-hint=auto
[618337:618337:0516/112446.273223:ERROR:wayland_connection.cc(138)] Failed to load wayland client libraries.
[618337:618337:0516/112446.273275:ERROR:ozone_platform_wayland.cc(226)] Failed to initialize Wayland platform
[618337:618337:0516/112446.273281:ERROR:env.cc(225)] The platform failed to initialize.  Exiting.
```
