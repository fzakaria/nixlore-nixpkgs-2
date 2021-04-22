From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Thu, 22 Apr 2021 19:35:50 +0000
Message-ID: <115523.c825131010@nixpkgs.nixlore.dev>
In-Reply-To: <115523@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#issuecomment-825131010
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm even more interested in having a test case now. I wonder if we should define another jre variation with only a couple of frequently used modules. `headless` is quite big, but we shouldn't define too many distinct variations, because that creates duplication bloat.
