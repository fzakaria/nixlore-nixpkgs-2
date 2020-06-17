From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix manual build -- blocks nixpkgs-unstable
Date: Wed, 17 Jun 2020 21:02:22 +0000
Message-ID: <90689.c645622921@nixpkgs.nixlore.dev>
In-Reply-To: <90689@nixpkgs.nixlore.dev>
References: <90689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90689#issuecomment-645622921
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I guess duplicated headers are breaking the documentation?

Yes. `pandoc` uses the title's slug as `xml:id`. This caused a duplicate since a paragraph in `stdenv.xml` already has the ID `build-phase`.
