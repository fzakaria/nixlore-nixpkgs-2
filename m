From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: update to 3.5.0
Date: Tue, 06 Oct 2020 08:57:44 +0000
Message-ID: <97497.c704130998@nixpkgs.nixlore.dev>
In-Reply-To: <97497@nixpkgs.nixlore.dev>
References: <97497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97497#issuecomment-704130998
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the real issue is https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/update-srcDeps.py stubbing functions to extract dependencies, it doesn't work anymore with more complex bazel WORKSPACE
https://github.com/bazelbuild/bazel/blob/7cfe416c5b702967b63cb2d9e2a2a2aefb8d2cac/WORKSPACE#L638
