From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildBazelPackage: fix sandboxed builds on darwin
Date: Mon, 19 Sep 2022 08:05:38 +0000
Message-ID: <147649.c1250696803@nixpkgs.nixlore.dev>
In-Reply-To: <147649@nixpkgs.nixlore.dev>
References: <147649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147649#issuecomment-1250696803
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suspension codepath isn't even used anymore: https://github.com/bazelbuild/bazel/blob/3297d9234e15515aa91cc887b3b12db7e1040b02/src/main/java/com/google/devtools/build/lib/buildeventstream/proto/build_event_stream.proto#L796-L795

Maybe we can remove it entirely.
