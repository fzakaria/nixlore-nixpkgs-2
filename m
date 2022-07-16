From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: service is not marked as failed even when process panics/dies
Date: Sat, 16 Jul 2022 11:06:31 +0000
Message-ID: <181713.c1186154139@nixpkgs.nixlore.dev>
In-Reply-To: <181713@nixpkgs.nixlore.dev>
References: <181713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181713#issuecomment-1186154139
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that we imported `SuccessExitStatus=2` from upstream in 2015: 9f191abad14fb10d3ef843e98ab055894248ca2d. I haven't yet found documentation for syncthing exit codes, but it's clear now that exit code `2` is not supposed to be a "success" in 2022.
