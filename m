From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Thu, 24 Jun 2021 01:06:28 +0000
Message-ID: <127389.c867256152@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-867256152
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that plasma has a new package: `ksystemstats`, which replaces `ksysguard` also as dependency of some of the others (e.g. `plasma-systemmonitor`, `plasma-workspace`, etc) to provide resources monitoring integration. I'm trying to build it locally, but there're some weird make errors. So far, `libksysguard`, `libnl` and `lm_sensors` are in its `buildInputs`.
