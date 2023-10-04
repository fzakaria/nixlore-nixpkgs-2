From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchpatch` silently strips binary sections
Date: Wed, 04 Oct 2023 18:12:38 +0000
Message-ID: <204320.c1747404697@nixpkgs.nixlore.dev>
In-Reply-To: <204320@nixpkgs.nixlore.dev>
References: <204320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204320#issuecomment-1747404697
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://github.com/twaugh/patchutils/issues/57

However, note that GNU patch does not seem to support Git binary diff format.
