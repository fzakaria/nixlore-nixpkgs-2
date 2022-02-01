From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TensorFlow ecosystem: `tensorflow` should never be in `propagatedBuildInputs`
Date: Tue, 01 Feb 2022 01:21:43 +0000
Message-ID: <157611.c1026386429@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611#issuecomment-1026386429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm. I'm assuming that it would be better to do this at the package set level.

something like:
```
import <nixpkgs> { config.withCuda = true; };
```
And then just determine behavior that way cc @fridh
