From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 15:13:09 +0000
Message-ID: <95369.c684927788@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-684927788
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ingenieroariel contacted me via irc, regarding merging this PR before branch-off. I really think we can and should do this.

Provided #96560 will get merged before branch-off. I am not sure about that. If not I think once we have this merged, backporting shortly after branch-off shouldn‘t be a problem, seeing that this is a fix, that has not really a danger of breaking anything (if it evaluates).

I think the main concerns at this point are about code maintainability. I will do one last review and run some tests, but I think a merge until friday should be completely doable.
