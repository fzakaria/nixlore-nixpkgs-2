From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Tue, 21 May 2024 21:12:38 +0000
Message-ID: <256864.c2123450766@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-2123450766
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently their "installation" is just "unzipping", and their "post-installation" is just about running a bash script. I suspect the failure is caused by `#!/bin/bash` (which could be modified as `#!/usr/bin/env bash`). I tried to quickly update the script with that, but it didn't work and the same error persists.
