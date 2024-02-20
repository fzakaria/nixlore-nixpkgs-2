From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Tue, 20 Feb 2024 02:44:07 +0000
Message-ID: <170042.c1953397796@nixpkgs.nixlore.dev>
In-Reply-To: <170042@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#issuecomment-1953397796
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with suggestions from @AndersonTorres (however I had to change `stdenv.hostPlatform.isStatic` into `!stdenv.hostPlatform.isStatic` instead).
