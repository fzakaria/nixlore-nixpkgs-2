From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: remove qtwebkit
Date: Sun, 20 Nov 2022 09:44:03 +0000
Message-ID: <202024.c1321083238@nixpkgs.nixlore.dev>
In-Reply-To: <202024@nixpkgs.nixlore.dev>
References: <202024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202024#issuecomment-1321083238
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit:
Version 15.35.7 does not work with `qtwebkit`. I didn't get it to run in any way. Even adding `libsForQt.full` to `buildInputs` `propagatedBuildInputs` or `runtimeDependencies` does not make teamviewer start. 

The daemon starts without issues. The client not. Sometimes the teamviewer startup script stalls with a blinking cursor, sometimes it exits without error message. Something seems to be missing in newer versions.

Tested in a VM to match the systemd service teamveriwer version.
