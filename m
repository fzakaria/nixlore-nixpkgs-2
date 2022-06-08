From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: build from source
Date: Wed, 08 Jun 2022 07:16:54 +0000
Message-ID: <174082.c1149552213@nixpkgs.nixlore.dev>
In-Reply-To: <174082@nixpkgs.nixlore.dev>
References: <174082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174082#issuecomment-1149552213
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's neat, but it doesn't build with Gradle 5, only works with 6 or 7:
```
<===----------> 30% EXECUTING [4s]> :jar
> Task :startScripts FAILED

FAILURE: Build failed with an exception.

* What went wrong:
A problem was found with the configuration of task ':startScripts'.
> No value has been specified for property 'mainClassName'.
```
Full log: https://gist.github.com/jakubgs/d8c736c83dc20b6ad43d897f913692de
