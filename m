From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Fri, 17 Mar 2023 17:00:58 +0000
Message-ID: <219906.c1474134366@nixpkgs.nixlore.dev>
In-Reply-To: <219906@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#issuecomment-1474134366
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadn't seen this PR come by, I'm thinking it might be good to do like GitLab runners and allow the user to configure multiple agents: I want to be able to run an `exec` runner as well as a `docker` runner for example.

@Janik-Haag what do you think of my proposal? I think that should be a pretty straight-forward refactor, I can take care of it if I find the time during the week-end.
