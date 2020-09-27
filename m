From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 04:33:06 +0000
Message-ID: <98598.c699584018@nixpkgs.nixlore.dev>
In-Reply-To: <98598@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#issuecomment-699584018
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you'll need to use the substituteAll as the expression instead of the original patch? As is it seems like the parse error is coming up because it's just a free-floating expression in the middle of your record
