From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ashuffle: 3.4.0 -> 3.10.1
Date: Thu, 18 Feb 2021 19:45:25 +0000
Message-ID: <113413.c781592026@nixpkgs.nixlore.dev>
In-Reply-To: <113413@nixpkgs.nixlore.dev>
References: <113413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113413#issuecomment-781592026
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 While `ashuffle` itself builds with `meson`, its git submodules use `cmake`, so both are needed in `nativeBuildInputs`. See previous discussion here: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432827075
