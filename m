From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 13:40:05 +0000
Message-ID: <102225.c720090263@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720090263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A flag is less complex to understand and adds little overhead IMO.

having to set a flag if I want to download things from a group is not very intuitiv for people coming from GitHub, GitLab or Gitea because they all don't have that difference.

> I think we should keep the owner naming for what you are referring as user, even if a group is technically an owner, because that's how the other fetchers are naming it.

Didn't you come to the conclusion that groups on sourcehut are a bit different from all other platforms? Than the fetcher can also be a bit different.

The fetcher is new and we are not breaking anything so we can do it right the first time.

And if users are confused we can throw an explanation if they pass owner into the fetcher.
