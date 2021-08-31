From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Tue, 31 Aug 2021 20:09:07 +0000
Message-ID: <124378.c909589602@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-909589602
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as naming goes, I think we need to keep two components, see https://www.cockroachlabs.com/docs/releases/index.html#release-naming
>A major release is produced twice a year indicating major enhancements to product functionality. A change in the YY.R component denotes a major release.

So a 21.2 when it comes it should be a separate package IMO to allow users to upgrade when they want.
Unsure about keeping 20.1. It *is* EOL, so it would need a deprecation warning and keeping it as a default is bad, but I don't know what to do about people who use it right now. What is the policy for postgres?
