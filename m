From: "marcelmanz" <marcelmanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x1 nano fn keys and other issues
Date: Sun, 13 Mar 2022 18:47:43 +0000
Message-ID: <116962.c1066160289@nixpkgs.nixlore.dev>
In-Reply-To: <116962@nixpkgs.nixlore.dev>
References: <116962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116962#issuecomment-1066160289
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok for me this did the fix:

- fix sound:
For me it was only going into `volumeicon` preferences via right-click menu -> Hotkeys -> enable `VolumeUp`, `VolumeDown` and `Mute`. Yes, I know...

- fix brightness:
add `services.illum.enable = true;` to `configuration.nix` and rebuild.
