From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Mon, 13 Sep 2021 12:55:00 +0000
Message-ID: <137512.c918161080@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-918161080
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this PR needs to download a patch for kitty after I made a PR upstream and add `UserNotifications` to the build inputs either if it exists or alternatively if the macOS SDK is >= 11.0, since that framework does not exist in the older SDK. Any ideas how to do that detection?
