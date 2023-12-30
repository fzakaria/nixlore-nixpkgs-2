From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage cannot start Jupyter notebook
Date: Sat, 30 Dec 2023 21:55:50 +0000
Message-ID: <258458.c1872613877@nixpkgs.nixlore.dev>
In-Reply-To: <258458@nixpkgs.nixlore.dev>
References: <258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258458#issuecomment-1872613877
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer, this works fairly well.

Considering the time to expect until upstream has support for recent `notebook`, I'm not sure whether it would make sense to add `nbclassic` as a dependency and document the situation, so users have somewhat seamless access to notebook functionality.

Anyway, I'm glad it's usable for now.
