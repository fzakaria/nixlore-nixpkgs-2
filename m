From: "replicant1197" <replicant1197@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix plugin path discovery for Qt 6
Date: Fri, 09 Jun 2023 03:21:55 +0000
Message-ID: <236770.c1583906477@nixpkgs.nixlore.dev>
In-Reply-To: <236770@nixpkgs.nixlore.dev>
References: <236770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236770#issuecomment-1583906477
X-GitHub-Login: replicant1197
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I appreciate your feedback. This does bring us at a crossroads though. I've actually been investigating this problem over the course of a year, whenever I've had time to investigate, and largely in isolation. I've tried reaching out in the relevant community channels for advice but to no avail. This is the first time I've had my Qt 6 applications working with fcitx so I'm just looking for a solution.

As it stands, this is how it's currently implemented for Qt 5. I do feel like consistency is better than inconsistency but I am open to the idea that the old implementation is possibly incorrect and that it should be revised to utilize the new strategy you proposed. That, however, is beyond the scope of this PR. Qt 6 applications are currently not working and I would like to fix that.

Moreover, I have to disagree that it "is already done" considering—sorry for repeating myself—Qt 6 applications are currently unable to find certain Qt 6 plugins, like fcitx.

What is your concrete proposal to move forward?
