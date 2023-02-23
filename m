From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.16.3 -> 1.20.0
Date: Thu, 23 Feb 2023 21:37:58 +0000
Message-ID: <217909.c1442464510@nixpkgs.nixlore.dev>
In-Reply-To: <217909@nixpkgs.nixlore.dev>
References: <217909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217909#issuecomment-1442464510
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to handle the backport to stable on this one.
We are using the binary package, the release notes mention some deprecation and some potential security issues in the dependencies. Maybe our best/only choice is to mark the package on stable with `knownVulnerabilities`?
