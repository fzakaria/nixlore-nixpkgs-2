From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: package should not set permissions
Date: Sat, 27 Nov 2021 05:29:12 +0000
Message-ID: <147239.c980506200@nixpkgs.nixlore.dev>
In-Reply-To: <147239@nixpkgs.nixlore.dev>
References: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239#issuecomment-980506200
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monokrome, yes, with https://github.com/NixOS/nixpkgs/pull/147324 `downloadDirPermissions` would default to `null`, and `system.activationScripts.transmission-daemon` would only be enabled if `downloadDirPermissions` is set to some permissions.
