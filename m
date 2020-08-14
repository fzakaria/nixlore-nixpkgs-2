From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_3: use less resources when building Bazel
Date: Fri, 14 Aug 2020 22:19:28 +0000
Message-ID: <95214.c674294839@nixpkgs.nixlore.dev>
In-Reply-To: <95214@nixpkgs.nixlore.dev>
References: <95214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95214#issuecomment-674294839
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not darwin specific. My system is a 6 core xeon and 64Gb RAM, building Bazel on my system always crashes it due to a very high load average. The build time should not increase by much, in fact on my system it stayed the same, but it does not crash.
