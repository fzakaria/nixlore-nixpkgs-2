From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor gccForLibs so gcc isn't inadvertently compiled
Date: Wed, 20 Jan 2021 07:52:31 +0000
Message-ID: <100686.c763409413@nixpkgs.nixlore.dev>
In-Reply-To: <100686@nixpkgs.nixlore.dev>
References: <100686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100686#issuecomment-763409413
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #110101 may supercede this. Both fixes in that are required for iOS to work (bootstrap?). The gccForLibs change has a similar effect as this one, it's just simpler.
