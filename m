From: "Mephistophiles" <Mephistophiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.5.3 -> 0.11.0
Date: Fri, 03 Dec 2021 11:30:50 +0000
Message-ID: <148020.c985444956@nixpkgs.nixlore.dev>
In-Reply-To: <148020@nixpkgs.nixlore.dev>
References: <148020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148020#issuecomment-985444956
X-GitHub-Login: Mephistophiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `git::should_canonicalize` failed on darwin, any reasons it is failing and shall we skip it on darwin?
> 
> I'll check why this crash happened.

Yeah, this test assumes that is runs from `/Users/` directory
