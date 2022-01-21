From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Fri, 21 Jan 2022 10:17:46 +0000
Message-ID: <155523.c1018370120@nixpkgs.nixlore.dev>
In-Reply-To: <155523@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#issuecomment-1018370120
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert when it comes to dependencies between core packages, but I'd say it's ok.

I checked that there aren't any dependency cycles between `gtk-doc`, `libxslt`, `docbook_xsl` and `p11-kit` (besides these are only needed at build time) and indeed there aren't. Plus, the closure size of the bin output doesn't practically change when adding the man pages.
