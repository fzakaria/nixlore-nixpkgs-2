From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Sun, 10 Apr 2022 19:10:37 +0000
Message-ID: <147307.c1094350847@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-1094350847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are running into https://github.com/sebageek/servefile/blob/master/servefile/servefile.py#L891= because we probably do not have ipconfig or ip. I don't know if adding one of them (probably ip) to checkInputs already solves the issue.
