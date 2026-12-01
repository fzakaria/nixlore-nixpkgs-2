From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/substitute does not allow spaces in arguments
Date: Tue, 01 Dec 2026 10:50:30 +0000
Message-ID: <178438.c7308804835@nixpkgs.nixlore.dev>
In-Reply-To: <178438@nixpkgs.nixlore.dev>
References: <178438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178438#issuecomment-7308804835
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/593818 . I many cases using `replaceVars` would be preferred.
