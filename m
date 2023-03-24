From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Codeowners errors
Date: Fri, 24 Mar 2023 10:02:23 +0000
Message-ID: <217312.c1482543063@nixpkgs.nixlore.dev>
In-Reply-To: <217312@nixpkgs.nixlore.dev>
References: <217312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217312#issuecomment-1482543063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What errors does it cause?

see the banner in https://github.com/NixOS/nixpkgs/blob/master/.github/CODEOWNERS

> so perhaps it will be fixed eventually.

Maybe, eventually.

> But it doesn't seem like having these extra entries is a functional problem

It creates a reviewing problem. It is way easier to verify that the codeowners file is correct if it is green on master and any change can be verified that it is valid, by just looking at the banner. Right now you need to filter out the already none working entries and if something is overlooked it creates confusion why things are not working and a false sense of security.

> and not nbp

Yes, so we should clean it up, so that no one expects that nbp is pinged.
