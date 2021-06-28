From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: pass 'withX' to dbus
Date: Mon, 28 Jun 2021 21:04:55 +0000
Message-ID: <128140.c870040832@nixpkgs.nixlore.dev>
In-Reply-To: <128140@nixpkgs.nixlore.dev>
References: <128140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128140#issuecomment-870040832
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't mind the goal of this PR the implementation feels a bit hacky and ad-hoc.
Also the resulting closure size difference is not that impressive so I'm not sure it's worth the hackiness.
