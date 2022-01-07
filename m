From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-beam: init at 2.35.0
Date: Fri, 07 Jan 2022 17:04:00 +0000
Message-ID: <153780.c1007574340@nixpkgs.nixlore.dev>
In-Reply-To: <153780@nixpkgs.nixlore.dev>
References: <153780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153780#issuecomment-1007574340
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled `cython` (should improve performance) and fixed an issue with casting that was appearing regardless of whether `cython` was enabled or not (https://issues.apache.org/jira/browse/BEAM-9324).
