From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Tue, 08 Dec 2020 16:31:03 +0000
Message-ID: <104292.c740743683@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#issuecomment-740743683
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think further comments (either from you or me) after a rewiew reset the status to awaiting_reviewer

Only comments from the PR author ([implementation](https://github.com/timokau/marvin-mk2/blob/34c1b7fa98dd48044c4819f84f5fc98617a8c49b/marvin/status.py#L81)). Probably [this](https://github.com/NixOS/nixpkgs/pull/104292#discussion_r535455679) comment. Its maybe a bit of an over-eager heuristic. The intent is to err on the side of `awaiting_reviewer`, since nagging only happens in that status. `awaiting_changes` is kind of the "abandoned PR sink", so I want to avoid putting PRs there on accident. The status doesn't have to be entirely correct, it only really matters if there are three days without activity. Still, there is room for improvement.
