From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.7.1 -> 1.7.2
Date: Wed, 15 Feb 2023 16:48:27 +0000
Message-ID: <216478.c1431671011@nixpkgs.nixlore.dev>
In-Reply-To: <216478@nixpkgs.nixlore.dev>
References: <216478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216478#issuecomment-1431671011
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to have to take some time to think about this update.

It introduces loading a Linux library, and the path to the library is hard-coded. See https://github.com/sparrowwallet/sparrow/commit/967cf0cdfa69ca7c9bd6c9bfa7d8ec348521ecca#diff-4b452844e61f675ae4eaf224bc46cd958ea887a1942b2c229332194ee4fc694dR31

I also don't have the hardware to test that part of the code. Either I'll have to use `buildFHSUserEnv` or scrap the package and re-create it so that it builds from source,  which would mean no more automatic updates.
