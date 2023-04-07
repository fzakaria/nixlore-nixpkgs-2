From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: fix pkg-config variable substitutions
Date: Fri, 07 Apr 2023 20:40:02 +0000
Message-ID: <225084.r1376564076@nixpkgs.nixlore.dev>
In-Reply-To: <225084@nixpkgs.nixlore.dev>
References: <225084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225084#pullrequestreview-1376564076
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike patches, `substituteInPlace` does not fail when no replacements are done (e.g. upstream fixed the patch). To simplify cleanup work in the future, I'd suggest to include a one/two line comment and/or a link to the upstream discussion with a bit of context (i.e. explaining why the original patch is insufficient).
