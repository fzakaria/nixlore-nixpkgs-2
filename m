From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: remove hard-coding executable dep paths
Date: Sun, 10 Mar 2024 18:02:15 +0000
Message-ID: <208229.r1926615196@nixpkgs.nixlore.dev>
In-Reply-To: <208229@nixpkgs.nixlore.dev>
References: <208229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208229#pullrequestreview-1926615196
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Assuming upstream now inherits from PATH first, this looks good to me.

At the cost of closure bloat, having us fallback on the old commands might be the best user experience.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
