From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Wed, 12 Oct 2022 11:40:31 +0000
Message-ID: <194276.c1276021586@nixpkgs.nixlore.dev>
In-Reply-To: <194276@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#issuecomment-1276021586
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdarocha I removed the script for now.  I agree about it becoming out of date.  I'd love to find a way to do it based on package queries, but I haven't got to that yet.

The intention wasn't to encourage changes to the lock files.  It was to test changes to fetch-deps, nuget-to-nix, etc.  Some recent changes would have likely broken the update scripts for these packages.

I've updated the commit and PR messages.  I'm not particularly happy with the PR message, but I'm open to suggestions including splitting it up if that helps.
