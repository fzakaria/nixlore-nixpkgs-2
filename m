From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Sun, 24 Sep 2023 15:49:06 +0000
Message-ID: <256761.c1732601781@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-1732601781
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed minor changes that should improve UX:
- For `buildGo{Module,Package}`, `env` passed in arguments has higher precedence than what we set.
- Swapped `goPlatform.env.{build,host,target}` to `goPlatform.{build,host,target}.env`.

See force-push diff: https://github.com/NixOS/nixpkgs/compare/ee9fad8e046359fbfb95a22bb12ec03d60573204..4a9fc1744f937b84ea641a3d97beeba4935f772b
