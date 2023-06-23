From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: enable running on darwin
Date: Fri, 23 Jun 2023 22:25:50 +0000
Message-ID: <239473.c1605056554@nixpkgs.nixlore.dev>
In-Reply-To: <239473@nixpkgs.nixlore.dev>
References: <239473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239473#issuecomment-1605056554
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool. Successfully tested `{mkfs,fsck}.erofs` on `x86_64-darwin`; not familiar enough with erofs to do anything more expensive.

Does this mean we could avoid the Darwin builder having any persistent state at all? I didn't realize the remote builder protocol could work with an immutable store. Would there be a startup time impact from making the image or is it scoped down to only the required components for the builder that shouldn't change often?
