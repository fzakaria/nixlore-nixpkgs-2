From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Mar 2021 16:09:31 +0000
Message-ID: <112477.c798566091@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-798566091
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cw789 I agree with you that the new name is much better, and quite like the 1-to-1 relation with `mix` commands.

On the topic of the new `mixBuild`, I think we should open a new issue, or continue discussing on #105002, but my personal opinion is that since Elixir libraries are allowed to do basically anything at compile time, having built libraries package in nixpkgs is not feasible without maintenance work for each library, and deep understanding of what each library does at compile-time. The `mix.lock` issue of not being stable can be circumvented since it is a central point of the ecosystem, but maintaining each library seems harder unless we have a maintainer for each one, like we have for C libraries.
