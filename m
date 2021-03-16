From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catgirl: init at 1.6
Date: Tue, 16 Mar 2021 15:24:19 +0000
Message-ID: <115159.c800359529@nixpkgs.nixlore.dev>
In-Reply-To: <115159@nixpkgs.nixlore.dev>
References: <115159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115159#issuecomment-800359529
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last few PRs that I reviewed all had sorted build inputs, and I think it is a normal thing to do.
This does not apply to the argument list in the header: it is often not "simply" sorted, and there exist multiple conflicting conventions applied to different packages in nixpkgs.
