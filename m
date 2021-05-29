From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Sat, 29 May 2021 01:15:32 +0000
Message-ID: <124273.c850743390@nixpkgs.nixlore.dev>
In-Reply-To: <124273@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#issuecomment-850743390
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may want to automate cleanup of the `backport-***-to-***` branches or see about getting the action to submit the PRs from a forked repo (bot user).

Using a bot user would also mean actions aren't bypassed in the backport PRs (eg. `wait-for-ofborg`), the default github actions token isn't allowed to trigger other actions.
