From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Codeowners: update teams and add entry for GNOME
Date: Sun, 11 Sep 2022 16:05:25 +0000
Message-ID: <146951.c1242994761@nixpkgs.nixlore.dev>
In-Reply-To: <146951@nixpkgs.nixlore.dev>
References: <146951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146951#issuecomment-1242994761
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, our experience with the Coq project has been to define a `pushers` team (equivalent to the `committers` team here) which has as many subteams as there are components (and being a member of a subteam automatically grants you write access). For a screenshot illustrating this, see Figure 3.4 in Section 3.7 of my [PhD thesis](https://hal.inria.fr/tel-02451322/document). A benefit of this approach is that when one of the team members reviews a PR, the review request disappears for all the team members.
