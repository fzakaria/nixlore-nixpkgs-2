From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Sun, 11 Sep 2022 11:25:40 +0000
Message-ID: <190325.c1242943265@nixpkgs.nixlore.dev>
In-Reply-To: <190325@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#issuecomment-1242943265
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have some really weird header issues on darwin. Both string and fcntl are included but partially unavailable, it may be some stray _XOPEN_SOURCE or similar define. Either way, darwin should be fixed or marked broken.
