From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btlejack: init at 2.0.0
Date: Mon, 08 Feb 2021 21:02:32 +0000
Message-ID: <92045.c775459520@nixpkgs.nixlore.dev>
In-Reply-To: <92045@nixpkgs.nixlore.dev>
References: <92045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92045#issuecomment-775459520
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased this PR another time. In the meantime, `halo`, `log-symbols`, and `spinners` were added via #110565.

__Edit:__ I also removed the `cursor` package, as it was only required for a transitive dependency. Thus, this PR is now down to just adding `btlejack`.
