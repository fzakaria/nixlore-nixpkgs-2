From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine64: wine64-preloader crashes intermittently on macOS 13.3
Date: Wed, 08 Jan 2025 21:39:47 +0000
Message-ID: <224209.c2578719159@nixpkgs.nixlore.dev>
In-Reply-To: <224209@nixpkgs.nixlore.dev>
References: <224209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224209#issuecomment-2578719159
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wine no longer uses the preloader on Darwin, so it’s unlikely this particular issue will occur again in the future. It instead uses a linker feature (supported by the version of ld64 in nixpkgs) to accomplish the same goal.
