From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Wed, 30 Jun 2021 13:18:09 +0000
Message-ID: <128300.c871397000@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#issuecomment-871397000
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haskell Team has finished it’s timezone spreading discussion and we have found a conclusion. We would like master -> haskell-updates merges to happen every 24h.

Now I see a few ways forward:
a) Remove the haskell-updates listing from this pr and create a second file with another rhythm.
b) change the rhythm in this file, but I guess that won‘t fit for all use cases
c) Build a feature with conditionals into this workflow so that some jobs are not run everytime. Maybe other merges also would profit from that feature?

I am okay with either of those.
