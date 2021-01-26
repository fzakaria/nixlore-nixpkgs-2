From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 11:56:52 +0000
Message-ID: <98209.c767495519@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767495519
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> alternatively this could probably be added as a build input to the nixos test and the nixos test could be called on all agda prs?

This is what I tried originally in https://github.com/NixOS/nixpkgs/pull/98214. We can still go ahead with that for a while, and when it becomes too much effort to ask ofborg manually all the time, we can look into automatically testing?
