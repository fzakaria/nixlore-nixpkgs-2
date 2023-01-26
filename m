From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: stop considering armv8a able to execute armv7l
Date: Thu, 26 Jan 2023 09:22:00 +0000
Message-ID: <211950.c1404735653@nixpkgs.nixlore.dev>
In-Reply-To: <211950@nixpkgs.nixlore.dev>
References: <211950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211950#issuecomment-1404735653
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 armv8a is the "application" profile that is meant to, well, run user applications.

Wikipedia claims armv8/aarch64 generally should be able to run aarch32 aswell but, evidently, that's not true in the real world.
