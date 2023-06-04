From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Sun, 04 Jun 2023 05:08:47 +0000
Message-ID: <224201.c1575393359@nixpkgs.nixlore.dev>
In-Reply-To: <224201@nixpkgs.nixlore.dev>
References: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201#issuecomment-1575393359
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1371303817 and https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1377901344, and the [MongoDB upgrade instructions](https://www.mongodb.com/docs/manual/release-notes/4.0-upgrade-standalone/). Following the appropriate upgrade sequence and using `setFeatureCompatibilityVersion` as described in the update docs, I was able to get mongodb 4.4 working with Unifi Controller 6 on NixOS 23.05.
