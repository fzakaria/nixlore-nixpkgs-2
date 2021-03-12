From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Fri, 12 Mar 2021 18:05:06 +0000
Message-ID: <111975.c797662097@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-797662097
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks. should I ditch the wrapper and call the fatjar directly then ?

Yes, only copy the jar and create a simple script in `bin` calling it with all arguments passed through.

Maybe we should call the script something other than `parser` though. How about `bazel-execlog-parser`?!
