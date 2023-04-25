From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] envoy: 1.23.1 -> 1.23.7
Date: Tue, 25 Apr 2023 22:39:13 +0000
Message-ID: <227879.c1522508685@nixpkgs.nixlore.dev>
In-Reply-To: <227879@nixpkgs.nixlore.dev>
References: <227879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227879#issuecomment-1522508685
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg also succeeded when you pushed the patch, maybe there is a date related issue?

I took a quick look at their build process and clearly it is not trivial, this is far outside my level of Bazel-foo (and I saw patches for V8 and Protobuf in there, this is enough to scare me). Unless someone is willing to deal with it, marking it with `knownVulnerabilities` is likely to be our only viable option at the moment.
