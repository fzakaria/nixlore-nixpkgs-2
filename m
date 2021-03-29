From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 18:27:11 +0000
Message-ID: <115368.c809610185@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809610185
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any trick for figuring _that_ out, when everything _seems_ okay packaging-wise, but without any error things definitely aren't?

Run the program under `strace`. Look for `ENOENT` results from `stat` and `open`.
