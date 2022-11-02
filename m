From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm-mobile-greeter: init at 2022-10-30
Date: Wed, 02 Nov 2022 20:08:49 +0000
Message-ID: <199154.c1301170732@nixpkgs.nixlore.dev>
In-Reply-To: <199154@nixpkgs.nixlore.dev>
References: <199154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199154#issuecomment-1301170732
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any plans for upstream to bump their libhandy version? Actually `libhandy_0` is something I want to remove [as soon as fractal made a new version](https://github.com/NixOS/nixpkgs/pull/148088#issuecomment-1151062578) 🙈

i don’t think the original developer (Raatty) has plans for this. but during the course of packaging for Nix i had to update other things in Cargo.lock and Raatty was quick to respond when i sent them a small patch.

so if the rest of the package looks good to everyone, i could take a stab at removing the libhandy_0 dep later this week & forward that upstream. i have no sense of how involved that is, but the project as a whole isn’t too large, so hopefully it’s manageable. would you be happy with the PR otherwise if i were to do this?
