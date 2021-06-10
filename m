From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: needs networkmanager to avoid crash for some users
Date: Thu, 10 Jun 2021 22:30:34 +0000
Message-ID: <126381.c859124441@nixpkgs.nixlore.dev>
In-Reply-To: <126381@nixpkgs.nixlore.dev>
References: <126381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126381#issuecomment-859124441
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/ValveSoftware/steam-for-linux/issues/7832 this is due to a compatibility problem between Steam's bundled libnm and the host's networkmanager. Network configurations which the host's networkmanager understands, but not Steam's, causes a crash.

Steam's runtime is being updated to fix the problem upstream.
