From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify, can't override nss
Date: Mon, 01 May 2023 16:01:18 +0000
Message-ID: <227449.c1529880546@nixpkgs.nixlore.dev>
In-Reply-To: <227449@nixpkgs.nixlore.dev>
References: <227449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227449#issuecomment-1529880546
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re your actual problem: IMHO the structuring of the package currently isn't very nice anyway, so I'd be open to a PR that improves the situation (i.e. to be able to do `spotify.override { actual spotify override thiings here }`).
