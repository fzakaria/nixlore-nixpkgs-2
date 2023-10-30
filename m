From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Mon, 30 Oct 2023 14:14:49 +0000
Message-ID: <250306.c1785311258@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1785311258
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created a PR to use 1.0 branch here: https://github.com/NixOS/nixpkgs/pull/264362
Tests run during build, the custom ones did no longer work. Also had to change the dependencies, tessaract is no longer needed.
