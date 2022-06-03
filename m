From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Fri, 03 Jun 2022 09:04:36 +0000
Message-ID: <172376.c1145757343@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1145757343
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnjameswhitman After switching the xc away from hooks it indeed looked better and I've added libiconv for darwin failing on it for unexplored reasons and it seems to pass. If you can try this out and see if it would work I will look into the specifics of those dependencies and begin addressing @SuperSandro2000 earlier review comments and other things related to getting this out of draft.
