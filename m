From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Fri, 29 Mar 2024 15:11:41 +0000
Message-ID: <209794.r1968739282@nixpkgs.nixlore.dev>
In-Reply-To: <209794@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#pullrequestreview-1968739282
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to change my original feedback about compiling from source being preferable on the basis that one of the dependencies for this isn't available for darwin in nixpkgs, it only works on linux. I don't think it's fair to make this PR contingent on fixing that, as well. It would be nice to add a comment, maybe?

"Downloading as binary package for now because compiling from source requires wails, which is currently only available for linux in nixpkgs."

What do y'all think?
