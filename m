From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Tue, 20 Sep 2022 15:30:44 +0000
Message-ID: <192086.c1252531330@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1252531330
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, https://github.com/NixOS/nixpkgs/commit/9deb7f8aae431ed7725cfaa13edf8645d19d91f2#commitcomment-7626782: I was expecting something like this, but I think it happens more rarely than any of the issues with argv[0]. Also there's the benefit that you won't see .something-wrapped in top/pgrep/ps.
