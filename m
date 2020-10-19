From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Mon, 19 Oct 2020 16:15:26 +0000
Message-ID: <100143.c712275409@nixpkgs.nixlore.dev>
In-Reply-To: <100143@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#issuecomment-712275409
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar: Thanks a lot for your feedback and please excuse the delay on my side.

I updated the PR to use `lib.strings.enableFeature`. This resulted in a _forced_ enabling which brought up some errors which were silenced before. For example the GTK3 version requires Python 3 and other Python packages. I adjusted the PR accordingly.

Furthermore, a new Claws release came along the way, which I included in this PR.
