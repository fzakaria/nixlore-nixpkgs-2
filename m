From: "flyx" <flyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Mon, 08 Aug 2022 20:32:12 +0000
Message-ID: <171878.c1208581602@nixpkgs.nixlore.dev>
In-Reply-To: <171878@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#issuecomment-1208581602
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Thanks for the review. I addressed your comments. Since Seafile has already a test, I simply added WebDAV subtests to it. Testing those showed that I forgot adding my packages to `top-level`, which I fixed. Running the test runs into an error in the seahub part (missing module 'drafts') and I haven't been able to figure out why, but perhaps I am simply running the test the wrong way…
