From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staruml: mark broken cause it is packaged incorrectly
Date: Fri, 04 Dec 2020 09:36:38 +0000
Message-ID: <105855.r544795246@nixpkgs.nixlore.dev>
In-Reply-To: <105855@nixpkgs.nixlore.dev>
References: <105855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105855#pullrequestreview-544795246
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this should be marked broken.  It builds fine, and runs fine as well.

But yes, the deb package shouldn't be extracted to `$out/bin`.
