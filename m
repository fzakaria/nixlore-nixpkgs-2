From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: from 7.6.1 to 7.8.0 + fix builds
Date: Wed, 28 Apr 2021 01:09:03 +0000
Message-ID: <120953.r646514746@nixpkgs.nixlore.dev>
In-Reply-To: <120953@nixpkgs.nixlore.dev>
References: <120953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120953#pullrequestreview-646514746
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Adding the `doCheck = false` looks like it's working. I tested this exact changeset on macOS Catalina 10.15.7 via local `nixpkgs` repository. ✅

Reviewed-by: rpearce <rpearce@users.noreply.github.com>
