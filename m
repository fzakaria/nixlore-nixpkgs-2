From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: fix build with clang 16
Date: Sat, 15 Jul 2023 14:20:06 +0000
Message-ID: <243558.c1636783165@nixpkgs.nixlore.dev>
In-Reply-To: <243558@nixpkgs.nixlore.dev>
References: <243558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243558#issuecomment-1636783165
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For x86_64-darwin, borgbackup and diffoscope are failing due to e2fsprogs. That failure should be fixed in staging with the stdenv rework and CF updates.
