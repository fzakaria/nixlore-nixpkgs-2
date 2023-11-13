From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db-rest: init at 6.0.3
Date: Mon, 13 Nov 2023 18:41:42 +0000
Message-ID: <253655.r1727974853@nixpkgs.nixlore.dev>
In-Reply-To: <253655@nixpkgs.nixlore.dev>
References: <253655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253655#pullrequestreview-1727974853
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good! I left a few nits and a question. The most important thing is to not use string coercion for build-native code and looking into running `npm prune` if you'll be overriding the default install phase

Thank you for your contribution!
