From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ardour_5 fails to build: error: invalid conversion from 'volatile void*' to 'void*'
Date: Mon, 27 Sep 2021 23:59:34 +0000
Message-ID: <139549.c928474061@nixpkgs.nixlore.dev>
In-Reply-To: <139549@nixpkgs.nixlore.dev>
References: <139549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139549#issuecomment-928474061
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prepared a PR which drops ardour_5 if we decide to go this way: https://github.com/NixOS/nixpkgs/pull/139670
