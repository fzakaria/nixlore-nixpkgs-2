From: "jsierles" <jsierles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix x86_64-darwin build
Date: Tue, 01 Mar 2022 16:24:19 +0000
Message-ID: <149901.c1055620534@nixpkgs.nixlore.dev>
In-Reply-To: <149901@nixpkgs.nixlore.dev>
References: <149901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149901#issuecomment-1055620534
X-GitHub-Login: jsierles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks builds of the `grpc` gem beyond `v.0.31` due to the substitution rule for `libtool` not matching the contents of `extconf.rb`. Is there another way this could be achieved without using substitutions? See https://github.com/grpc/grpc/blob/master/src/ruby/ext/grpc/extconf.rb#L43-L46
