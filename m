From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] aliases: fix eval
Date: Wed, 18 Aug 2021 06:49:14 +0000
Message-ID: <134594.c900864205@nixpkgs.nixlore.dev>
In-Reply-To: <134594@nixpkgs.nixlore.dev>
References: <134594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134594#issuecomment-900864205
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the ofborg checks locally (https://github.com/NixOS/ofborg#running-meta-checks-locally) which revealed more evaluation errors. It turned out there were some more eval failures after linux_5_12, in the hardened linux packages. These should all be resolved now.
