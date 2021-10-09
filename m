From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.11.5 -> 0.11.6
Date: Sat, 09 Oct 2021 19:03:40 +0000
Message-ID: <138541.c939346886@nixpkgs.nixlore.dev>
In-Reply-To: <138541@nixpkgs.nixlore.dev>
References: <138541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138541#issuecomment-939346886
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AVX2 requires haswell right? We should definitely patch that out IMO. However I don't think it should hold up this security fix if it's nontrivial.
