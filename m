From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add multiple versions
Date: Fri, 03 Feb 2023 10:46:02 +0000
Message-ID: <214026.c1415680270@nixpkgs.nixlore.dev>
In-Reply-To: <214026@nixpkgs.nixlore.dev>
References: <214026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214026#issuecomment-1415680270
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okay keeping 1.23 since it's in "maintenance mode" for a couple weeks yet. If, hypothetically, there were a CVE that were patched for 1.23, and someone were using an older nixpkgs with an insecure 1.23, it would be safest for them to update to the latest patch version of 1.23 to be secure.

I think that's a reasonable enough argument for keeping it around, and then dropping it once it won't see security releases (admittedly, in 3 weeks).

I, personally, expect that going forward it won't be much of a burden to maintain a few extra older versions. Typically, maintenance work comes with upstream packaging changes, and those shouldn't happen for release branches, except in unusual cases.
 Once the update script is updated appropriately, we'll be able to just let the update script do it's job for historical supported versions.

I'll leave a separate review comment regarding the actual PR, but figured this discussion about what to keep would be easier to respond to separately.
