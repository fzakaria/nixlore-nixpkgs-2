From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty0.24.4 : "ld: -stack_size option can only be used when linking a main executable" in aarch64-darwin
Date: Thu, 31 Mar 2022 01:25:28 +0000
Message-ID: <165387.c1083936441@nixpkgs.nixlore.dev>
In-Reply-To: <165387@nixpkgs.nixlore.dev>
References: <165387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165387#issuecomment-1083936441
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alrighty, I've narrowed things down. The root cause is from #157775, in particular c7c3187d9897b304c85542130ece7bacc44906a9.

@veprbl, thoughts on reverting that commit? If so, any chance it could make it into the current `staging-next` push #165406?
