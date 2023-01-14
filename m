From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Sat, 14 Jan 2023 01:40:25 +0000
Message-ID: <157862.c1382627211@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1382627211
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that without sandboxing you might get a dependencies that mismatch and it can cause failure. Once I got a build issue because of my locale that wasn't unset. But ok I will un sandbox for this derivation. I was able to launch some test in sandbox mode.
