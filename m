From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: Allow configuring the package to use
Date: Wed, 18 Aug 2021 15:22:31 +0000
Message-ID: <134661.c901205839@nixpkgs.nixlore.dev>
In-Reply-To: <134661@nixpkgs.nixlore.dev>
References: <134661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134661#issuecomment-901205839
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, making overlays easier was exactly the intent! (Right now, it's hard to use overlays without either duplicating the whole package definition or running into infinite recursions; this change builds problem-free with the most trivial version-override overlay I could construct) (:
