From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 08 Aug 2025 14:17:24 +0000
Message-ID: <177555.c3168113720@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-3168113720
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeorin Thanks, that did the trick! 

FYI the `dbus-update-activation-environment` line also fixes https://github.com/NixOS/nixpkgs/issues/177900 for us `.xsession` users.
