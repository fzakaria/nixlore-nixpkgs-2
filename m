From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking: Set networking.search to [domain] by default
Date: Mon, 10 Aug 2020 04:34:33 +0000
Message-ID: <94986.c671157718@nixpkgs.nixlore.dev>
In-Reply-To: <94986@nixpkgs.nixlore.dev>
References: <94986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94986#issuecomment-671157718
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I mean, explicitly putting an empty `search` line into `resolv.conf` to disable the useless and actually harmful (imho) domain search list “feature”.
