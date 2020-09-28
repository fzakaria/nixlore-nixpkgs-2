From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Mon, 28 Sep 2020 12:01:14 +0000
Message-ID: <94345.c699963120@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-699963120
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read a bit more. Turns out, chruby is a script itself, and doesn't pull whole ruby with itself)

Although it's totally fine as a package, it still requires CHRUBY_ROOT environment variable. It would be nice to set it inside auto.fish and chruby.fish on patchPhase.
