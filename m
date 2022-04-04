From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] prometheus: fix build
Date: Mon, 04 Apr 2022 02:27:43 +0000
Message-ID: <166968.c1087046600@nixpkgs.nixlore.dev>
In-Reply-To: <166968@nixpkgs.nixlore.dev>
References: <166968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166968#issuecomment-1087046600
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq that does work, but idk if its ok to limit prometheus's builds to just those 2 binaries (probably yes :D). That being said there's definitely a bug in #161985. I've tracked it down and will open up a fix now.
