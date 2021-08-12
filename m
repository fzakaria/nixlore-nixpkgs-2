From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: remove
Date: Thu, 12 Aug 2021 08:41:53 +0000
Message-ID: <133587.c897456759@nixpkgs.nixlore.dev>
In-Reply-To: <133587@nixpkgs.nixlore.dev>
References: <133587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133587#issuecomment-897456759
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And when 5.13 hardened is released we should refuse to accept the pull request unless it is not dependent on `linux_latest` to prevent the situation where it blocks security updates like it does now.
