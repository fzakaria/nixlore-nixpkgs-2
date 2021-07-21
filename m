From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 21 Jul 2021 13:32:25 +0000
Message-ID: <126993.c884192962@nixpkgs.nixlore.dev>
In-Reply-To: <126993@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#issuecomment-884192962
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey  / @SuperSandro2000 I wonder if either of you tried to build the changes from `fetchurl` to `fetchFromGitHub`? AT least two packages changed in this way don't build anymore (eventlog, tidyp) and I see others that maybe need testing or reverting also.
