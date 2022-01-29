From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: 0.40.0 -> 0.43.1, opentelemetry-collector-contrib: init at 0.43.0
Date: Sat, 29 Jan 2022 09:33:54 +0000
Message-ID: <157001.c1024876231@nixpkgs.nixlore.dev>
In-Reply-To: <157001@nixpkgs.nixlore.dev>
References: <157001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157001#issuecomment-1024876231
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I just wanted to double check you and other's thoughts on moving the contrib version and if the release note and little message script were enough.

Also was there a reason the build was CGO_ENABLE 0 before? Just to get some library to build or was it to get a static binary to copy out to non-nix systems?
If thats the most typical usecase we can always put it back
