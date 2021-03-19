From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 19 Mar 2021 23:33:48 +0000
Message-ID: <116570.c803191091@nixpkgs.nixlore.dev>
In-Reply-To: <116570@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#issuecomment-803191091
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, got it. I saw a few overrides in `python-modules` and that seemed like the way to go, but now that I look, I see a lot of substituting version bounds also.

I changed it to relax the version bound. It builds and imports fine. I manually ran the tests (from the git repo) with the newer dependency version and they all pass.
