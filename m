From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Tue, 24 May 2022 13:40:41 +0000
Message-ID: <173520.c1135938609@nixpkgs.nixlore.dev>
In-Reply-To: <173520@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#issuecomment-1135938609
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that a big problem? It wraps once for the Python path, once for GApps & GIO, and once for putting the tools into the path.
I could add the tools into the extra arguments variables for one of these, but this seems more idiomatic.
Should I maybe move the two first wrappers into libexec before wrapping?
