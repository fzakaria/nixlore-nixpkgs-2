From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] elixir_1_6: remove
Date: Thu, 19 Nov 2020 16:35:15 +0000
Message-ID: <103971.c730492813@nixpkgs.nixlore.dev>
In-Reply-To: <103971@nixpkgs.nixlore.dev>
References: <103971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103971#issuecomment-730492813
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine to remove it. Elixir 1.11 is the most recent version and there have been no commits to the 1.6 branch for over two years. Ecto currently also expects 1.8+, which I sometimes use as a litmus test for versions because a couple core Elixir folks work on it.
