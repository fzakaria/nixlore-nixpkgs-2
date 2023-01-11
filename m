From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass hostEqualsTarget to builder
Date: Wed, 11 Jan 2023 07:44:39 +0000
Message-ID: <210097.c1378351404@nixpkgs.nixlore.dev>
In-Reply-To: <210097@nixpkgs.nixlore.dev>
References: <210097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210097#issuecomment-1378351404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns out to be unnecessary, and in fact a bad idea.  We should be sending more builds through the cross-codepath rather than the native-codepath.
