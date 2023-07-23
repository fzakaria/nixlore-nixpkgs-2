From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix detection of changed template unit specializations in switch-to-configuration.pl
Date: Sun, 23 Jul 2023 11:26:23 +0000
Message-ID: <232230.c1646814754@nixpkgs.nixlore.dev>
In-Reply-To: <232230@nixpkgs.nixlore.dev>
References: <232230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232230#issuecomment-1646814754
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I kind of forgot that this PR was still open. I've now finished the necessary test cases to make sure that this is working as expected.

(The @multi-user issue came from an unfinished test case that was setting wantedBy on the base unit instead of the instance specialization)
