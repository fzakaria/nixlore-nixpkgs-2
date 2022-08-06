From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: 4.6.6 -> 4.7.1
Date: Sat, 06 Aug 2022 14:45:32 +0000
Message-ID: <185419.c1207226931@nixpkgs.nixlore.dev>
In-Reply-To: <185419@nixpkgs.nixlore.dev>
References: <185419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185419#issuecomment-1207226931
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.7.x is an unstable release, bumping gtk4 to unstable for every package is IMO not an option. I'd suggest overriding it in the other package if necessary, rather than packaging an unstable release.
