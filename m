From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 22:15:33 +0000
Message-ID: <225277.c1500987685@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500987685
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos could you possibly try two outputs with one set to a fractional scale eg 1.5? Usually it either crashes immediately or after swapping the window between outputs a few times (<< 10). Waiting on chromiumDev build.
