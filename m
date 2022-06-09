From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 10:09:33 +0000
Message-ID: <176998.c1150933328@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150933328
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch 

> Then I see no reason to build the binary from source apart from (misguided) ideas about software purity.

Ah, I didn't want to suggest that there are no benefits from building from source.

I think my personal opinion is probably inline with yours (that software purity is not the absolute top-priority).  But in the case of Nixpkgs, by building PureScript from source, we can produce builds for many different architectures (including aarch64-linux and aarch64-darwin, both of which upstream doesn't provide).  And of course things like building with musl and statically-linking.
