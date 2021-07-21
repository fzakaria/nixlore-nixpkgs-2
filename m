From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Wed, 21 Jul 2021 23:47:18 +0000
Message-ID: <103560.c884568081@nixpkgs.nixlore.dev>
In-Reply-To: <103560@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#issuecomment-884568081
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas just tried 62fa08e315fedcf3bc2115c6abbcc18bcd86bdf0. I had to add `git` to `buildInputs` to avoid an error about missing git.

After that, it finished building successfully but then I got a hash mismatch for the FOD. Jar file nondeterminism I guess?
