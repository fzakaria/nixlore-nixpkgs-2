From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 18 Mar 2022 14:27:36 +0000
Message-ID: <153072.c1072463919@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1072463919
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the next steps are adding configuration options for `serverConf` and `nodeConf` using [freeform modules](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) and `lib.generators.toKeyValue`, and figuring out the issue @austinbutler is seeing.
