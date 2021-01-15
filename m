From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build
Date: Fri, 15 Jan 2021 21:09:20 +0000
Message-ID: <109420.c761198595@nixpkgs.nixlore.dev>
In-Reply-To: <109420@nixpkgs.nixlore.dev>
References: <109420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109420#issuecomment-761198595
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense why this is broken... but building Docker daemon / Moby does not really make sense on non-Linux, and build process has changed significantly. Could probably expose Moby source in different way maybe?
