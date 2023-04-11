From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtsp-simple-server: 0.21.6 -> 0.22.0
Date: Tue, 11 Apr 2023 15:03:45 +0000
Message-ID: <225750.c1503552438@nixpkgs.nixlore.dev>
In-Reply-To: <225750@nixpkgs.nixlore.dev>
References: <225750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225750#issuecomment-1503552438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It has been renamed to `mediamtx`, we should follow suit.

Thanks for the heads up! Renamed it, and since the default config file path has also changed to `mediamtx`, I added a `throw` to `aliases.nix`.
