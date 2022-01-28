From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: 0.40.0 -> 0.43.1, opentelemetry-collector-contrib: init at 0.43.0
Date: Fri, 28 Jan 2022 01:44:22 +0000
Message-ID: <157001.c1023806610@nixpkgs.nixlore.dev>
In-Reply-To: <157001@nixpkgs.nixlore.dev>
References: <157001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157001#issuecomment-1023806610
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell none of the other packages have os specific vendor hashes, and `proxyVendor` was specifically made to work around filesystem case insensitivity issue causing hashes for macOS and linux to differ, so it's expected to be the same.
I guess this is why I had to use `proxyVendor` before, though I had forgotten about it.
