From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manual: fix matrix room link
Date: Fri, 12 May 2023 20:45:00 +0000
Message-ID: <231523.c1546274549@nixpkgs.nixlore.dev>
In-Reply-To: <231523@nixpkgs.nixlore.dev>
References: <231523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231523#issuecomment-1546274549
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`#` is not *technically* allowed in fragments, escaping it as `%23` should fix things.
