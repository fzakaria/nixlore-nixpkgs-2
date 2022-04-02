From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Sat, 02 Apr 2022 07:16:44 +0000
Message-ID: <166502.r929540822@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#pullrequestreview-929540822
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that skipping if the platforms differ makes more sense. If this approach is taken, the build error should probably be silenced to avoid confusion. Not sure if this worked before flakes, this is actually my brother's issue and I got him started on flakes right away.
