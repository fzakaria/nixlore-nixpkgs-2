From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ActivityWatch
Date: Wed, 03 Nov 2021 21:43:56 +0000
Message-ID: <97379.c960144549@nixpkgs.nixlore.dev>
In-Reply-To: <97379@nixpkgs.nixlore.dev>
References: <97379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97379#issuecomment-960144549
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@meain helped me solve the above issue. Now I'm just trying to get the static folder that is built by `aw-webui` to be installed in the same folder as the `aw_server` site package, since it's looking for a `static` folder in the same path as `server.py`.
