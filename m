From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 8.6.3 -> 8.9.0
Date: Tue, 21 Dec 2021 22:09:58 +0000
Message-ID: <120556.c999127177@nixpkgs.nixlore.dev>
In-Reply-To: <120556@nixpkgs.nixlore.dev>
References: <120556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120556#issuecomment-999127177
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you might be right.

The related code section triggering the error in the Solr codebase seems to be https://github.com/apache/solr/blob/main/solr/core/src/java/org/apache/solr/schema/ManagedIndexSchema.java#L125-L145. A Git blame on this section does not show something interesting.
We might be able to pinpoint the issue if we determine where in the codebase the file is initially written.
