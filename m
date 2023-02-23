From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Thu, 23 Feb 2023 23:27:00 +0000
Message-ID: <217930.c1442566717@nixpkgs.nixlore.dev>
In-Reply-To: <217930@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#issuecomment-1442566717
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

973dc5b5c9221672ce83e3edbc614944ebd37af9 is mixing functional changes and reformatting. It is also missing a rationale for the functional change.

The attribute for changes to `firefox/common.nix` should be `buildMozillaMach`.
