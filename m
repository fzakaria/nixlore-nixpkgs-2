From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 27 Jun 2025 13:30:38 +0000
Message-ID: <259641.c3013102025@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3013102025
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could ask upstream COSMIC to update their `Cargo.lock` and then backport that commit, assuming `locales-rs` has a new release with that fix. I wouldn't be opposed to that. Definitely -1 to pointing `src` to anything other than the official repository.
