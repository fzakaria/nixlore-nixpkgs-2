From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ndk: init at 2.12.6
Date: Fri, 03 Feb 2023 07:20:19 +0000
Message-ID: <214122.c1415206661@nixpkgs.nixlore.dev>
In-Reply-To: <214122@nixpkgs.nixlore.dev>
References: <214122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214122#issuecomment-1415206661
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure how darwin works.
I'll try removing the optional requirements and check if it builds without them.

EDIT: I misunderstood the error. I thought a dependency was causing an issue, as the `cargo-ndk` doesn't require GUI, but apparently the build still needs it?
