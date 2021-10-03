From: "davidmhewitt" <davidmhewitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon should manage user session with systemd
Date: Sun, 03 Oct 2021 14:52:48 +0000
Message-ID: <101817.c932967198@nixpkgs.nixlore.dev>
In-Reply-To: <101817@nixpkgs.nixlore.dev>
References: <101817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101817#issuecomment-932967198
X-GitHub-Login: davidmhewitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your build log:

`Library libsystemd found: NO`

Looks like you need to pull in the systemd development libraries as a build dependency.

Probably should make that required if systemd support is enabled though so meson will fail with a missing dependency error.
