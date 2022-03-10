From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: 3.5.0 -> 3.6.0
Date: Thu, 10 Mar 2022 22:28:46 +0000
Message-ID: <160120.c1064569956@nixpkgs.nixlore.dev>
In-Reply-To: <160120@nixpkgs.nixlore.dev>
References: <160120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160120#issuecomment-1064569956
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverting speechd to 0.10.2 fixes both the Blightmud 3.5.0 tts build and the tentative 3.6.0 bump's but I think it will be better to get a 3.6.1 packaged by Blightmud when there is a tts/speech-dispatcher-rs release that works with speechd 0.11.1.

The `tts` and `speech-dispatcher` crates fixed the `speechd` 0.11.1 incompatibility. Once https://github.com/Blightmud/Blightmud/pull/557 is merged and a release cut we should be able to update the Nixpkg.
