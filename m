From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows/format-comment: init
Date: Sat, 01 May 2021 09:40:16 +0000
Message-ID: <121379.c830596879@nixpkgs.nixlore.dev>
In-Reply-To: <121379@nixpkgs.nixlore.dev>
References: <121379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121379#issuecomment-830596879
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wasn't expecting that we'd end up with another `/command` action so soon.

I'm planning to rewrite the rebase action to use repo dispatch via another action. This would allow us to drop the boilerplate and have more reliable commands. (would also cut down on GHA CI usage as the currently each command would run it's own CI job for a few seconds on every comment)

It would be much easier to only need to rewrite and test one action rather than two but I'm not going to have time to deal with it at least for a couple of weeks.
