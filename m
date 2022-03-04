From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Fri, 04 Mar 2022 17:59:40 +0000
Message-ID: <162790.c1059392421@nixpkgs.nixlore.dev>
In-Reply-To: <162790@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#issuecomment-1059392421
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't that what `meta` is for? A brief description and link to the homepage should already be present for all new packages.

The changelog is also already a meta attribute, unless we explicitly know a change might be dangerous I would say that's good enough. Most upstream package changes are not very relevant to us.
