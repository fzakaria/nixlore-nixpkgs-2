From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Tue, 10 Jan 2023 11:53:10 +0000
Message-ID: <205299.c1377145699@nixpkgs.nixlore.dev>
In-Reply-To: <205299@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#issuecomment-1377145699
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a new problem? javafx always has that suffix.

Yes (see /nix/store/w3h510lpzvmrb4wacw796czhr1pkb7vj-jabref-deps-5.6/org/openjfx/javafx-graphics/18/), but JabRef 5.6 on 7e27b838cd7ac90fed03d0d5a8487848c4b0b6d2 was able to build on aarch64-linux, so it is some issue introduced by either Gradle or the JabRef bump.
