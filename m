From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Thu, 20 Oct 2022 20:55:54 +0000
Message-ID: <196804.c1286139556@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1286139556
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't work. At least in 22.05, the `layer` tarball gets built before I have any chance to set `SOURCE_DATE_EPOCCH`. Honestly I just don't think this is possible with the tooling available (as you said). Thanks for looking at it! Closing for now.
