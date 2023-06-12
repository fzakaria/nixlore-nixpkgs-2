From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Mon, 12 Jun 2023 17:48:04 +0000
Message-ID: <236890.c1587797913@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1587797913
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual fix is https://github.com/LemmyNet/lemmy/pull/3002 btw, I have other stuff going on today but hopefully I can get to it by tomorrow. Nixpkgs could add the relevant part of its diff as a patch to work around this on older versions.
