From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Thu, 01 Sep 2022 01:04:43 +0000
Message-ID: <186106.c1233611835@nixpkgs.nixlore.dev>
In-Reply-To: <186106@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#issuecomment-1233611835
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got some more information upstream, I think the strict deps thing is due to our java setup: https://github.com/bazelbuild/bazel/pull/16146. I haven't been able to narrow it down any further than that, I'm ok with merging this as is and continuing looking into it later.
