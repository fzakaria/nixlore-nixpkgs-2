From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 10:25:38 +0000
Message-ID: <224366.c1495720673@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495720673
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd @euank I'm probably not the best person to weigh in on this, being a bit out of touch with the anki community. My main thought with linking to a discussion was just whether this was an "official" solution or at least something which has acceptance from a large portion of the community.

If I've understood your previous comments and a bit of light research, there is now an official sync server provided by Anki but it has worse backwards compatibility and is difficult to package for nix.

I think it's great to package ankisyncd-rs but I'm not so sure this should become the default implementation used in Nixpkgs given that there _is_ an official version. The anki project has hundreds of contributors and is 10 years old. This project is just a few years old and has 3 contributors (only 1 large contributor).

I would weigh those arguments against each other. Maybe we can also find some other Nix community members that use these packages to provide their opinion?
