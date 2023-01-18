From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Wed, 18 Jan 2023 08:47:11 +0000
Message-ID: <181787.c1386688992@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1386688992
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I have watchman building again on latest, I just had to update the cargo.lock.

My final quest will be to get to the bottom of why we need both `Cargo.lock` as well at the `cargo-lock.patch`
