From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.0.0 -> 4.1.0
Date: Tue, 25 May 2021 09:15:20 +0000
Message-ID: <123895.c847700456@nixpkgs.nixlore.dev>
In-Reply-To: <123895@nixpkgs.nixlore.dev>
References: <123895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123895#issuecomment-847700456
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timothyklim not very familiar with code around that patch
- does it change packaged bazel binary?
- is it to be applied to user WORKSPACE files only?

My first impression is that users simply need to use patched/suitable bazel-toolchains with bazel-4.1.0 and bazel itself can't be patched to be compatible with older versions. So unless we hit an issue compiling bazel 4.1..0 with bazel 4.1.0 (&rbe?) all should be fine?
