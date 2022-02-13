From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: drop needed comment, remove teams.pantheon.members from maintainers
Date: Sun, 13 Feb 2022 02:07:30 +0000
Message-ID: <159716.c1037673337@nixpkgs.nixlore.dev>
In-Reply-To: <159716@nixpkgs.nixlore.dev>
References: <159716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159716#issuecomment-1037673337
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @davidak @AndersonTorres

@davidak I am also removing you from maintainers, if you wish to add yourself personally, please feel free to do that in a follow-up PR. There are some other packages that teams.pantheon.members should no longer maintain simply because Pantheon no longer use them, e.g. `plank` (well this is the case after the 6 -> 7 bump, we no longer use plank in eOS 7) and `lightlocker` (removed in eOS 6), or the package is no longer part of Pantheon eco system, e.g. `khronos`, I try to still maintain them before I see people other than the team member is taking action on them.
