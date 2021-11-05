From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add new configuration options
Date: Fri, 05 Nov 2021 11:12:07 +0000
Message-ID: <142654.c961808167@nixpkgs.nixlore.dev>
In-Reply-To: <142654@nixpkgs.nixlore.dev>
References: <142654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142654#issuecomment-961808167
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk Thanks! Based on your branch, I finished up the remaining service discovery options. That said, I *think* this should be mergeable now but it'd be nice if you could look through it again before squashing and merging. A few thoughts from myself:

- The descriptions are more or less copypasta from the upstream documentation and don't always follow consitent formatting
- There a bunch of descriptions that contain something like 'Must be one of xyz', which is redundant with the `enum` type
- Sometimes links are written as `<link>` tags, sometimes they are just inlined. Same goes for `<literal>` and backticks.

As already discussed, we are blocked by #141477. Further though, a quick search gives a few PRs that would be invalidated once this is through: #111682 #136672 #124588 #112207
