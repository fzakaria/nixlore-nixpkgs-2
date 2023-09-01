From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.pytorch-pfn-extras
Date: Fri, 01 Sep 2023 18:02:01 +0000
Message-ID: <252741.c1703140576@nixpkgs.nixlore.dev>
In-Reply-To: <252741@nixpkgs.nixlore.dev>
References: <252741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252741#issuecomment-1703140576
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> protobuf is likely somewhere in the transitive closure of pytorch-pfn-extras dependencies

actually i take this back. the issue is that we have _two_ protobuf dependencies in the transitive closure with conflicting versions
