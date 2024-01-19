From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Flutter renderer: No available configurations for the given pixel format
Date: Fri, 19 Jan 2024 13:47:05 +0000
Message-ID: <248097.c1900455742@nixpkgs.nixlore.dev>
In-Reply-To: <248097@nixpkgs.nixlore.dev>
References: <248097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248097#issuecomment-1900455742
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue with `yubioath-flutter-6.2.0` after upgrading from NixOS 23.05 to 23.11. Actually, uninstalling it from the profile (`nix-env`) and re-installing it resolved the problem.
