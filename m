From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate: init at 21.11.5
Date: Tue, 06 Jun 2023 15:11:00 +0000
Message-ID: <145153.c1578951197@nixpkgs.nixlore.dev>
In-Reply-To: <145153@nixpkgs.nixlore.dev>
References: <145153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145153#issuecomment-1578951197
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @drupol

I believe many things in the build process and dependencies might have changed https://github.com/stargatedaw/stargate/releases/latest

To begin with, need to update the dependencies libcds https://github.com/d3v-t00Lz/libcds and pymarshal https://github.com/d3v-t00Lz/pymarshal to respective src.owner and latest version, which should be trivial.

I remember there were hardships in having to patch it as you see, and the fact the developer/maintainer said that in a future version would vendor dependencies (i think it was libsbsms?), ... this was in 2021. Also hardship in patching paths... Besides, I would not ask stargate developer/maintainer for any kind of support in packaging, as the developer seemed understandably more focused on development and platforms with most potential users, which of course discards Nix.

It is not a priority of mine packaging it anymore; today I use Zrythm. It is just really sad all the work and support gone into packaging it wasted like this.

So, I will do as you say, and close the PR.

Thank you everyone!
