From: "thkoch2001" <thkoch2001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specific changes to the default environment and not the specialised ones
Date: Sun, 26 Jul 2026 07:09:26 +0000
Message-ID: <176712.c5082485072@nixpkgs.nixlore.dev>
In-Reply-To: <176712@nixpkgs.nixlore.dev>
References: <176712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176712#issuecomment-5082485072
X-GitHub-Login: thkoch2001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this context it would maybe help to have a switch to turn off the building of the root config. Thus only the specialized contexts would be built and the root config would only be a place to define things common to all specializations.
This would make it trivial to migrate from one config to another, e.g. somebody switching from X11 to wayland or switching Desktop environments and eventually make the new config the default one and even later to delete the old config.
