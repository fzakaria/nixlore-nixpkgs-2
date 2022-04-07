From: "raymens" <raymens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 17.0.0 -> 18.3.0
Date: Thu, 07 Apr 2022 18:02:16 +0000
Message-ID: <159781.c1092045403@nixpkgs.nixlore.dev>
In-Reply-To: <159781@nixpkgs.nixlore.dev>
References: <159781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159781#issuecomment-1092045403
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This no longer compiles due to a change in glibc >= 2.34. This has been fixed starting from stellar-core 18.4.0 through an update to the catch2 dependency. I'm working on an updated PR for 18.5.0 (latest version).
