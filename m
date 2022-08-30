From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Tue, 30 Aug 2022 23:33:53 +0000
Message-ID: <186106.c1232276222@nixpkgs.nixlore.dev>
In-Reply-To: <186106@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#issuecomment-1232276222
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the darwin stdenv is quite confusing, hopefully we can remove it soon. You're right, the java error is due to something in the jdk, you can see some discussion in https://github.com/bazelbuild/bazel/issues/16109. It's already fixed upstream, but the fix hasn't made it through all the different ways you can configure the jdk.
