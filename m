From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-depgraph: init at 1.2.2
Date: Sun, 14 Nov 2021 18:02:05 +0000
Message-ID: <145972.c968337660@nixpkgs.nixlore.dev>
In-Reply-To: <145972@nixpkgs.nixlore.dev>
References: <145972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145972#issuecomment-968337660
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it in a rust repo prints what it seems to, but also these lines here:
```
crate from resolve not found in packages => dependencies, this should never happen!
crate from resolve not found in packages => dependencies, this should never happen!
crate from resolve not found in packages => dependencies, this should never happen!
crate from resolve not found in packages => dependencies, this should never happen!
crate from resolve not found in packages => dependencies, this should never happen!
```
At the top of the output, before the svg stuff
