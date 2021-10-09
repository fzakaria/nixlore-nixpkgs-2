From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sat, 09 Oct 2021 20:54:16 +0000
Message-ID: <140270.c939360178@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#issuecomment-939360178
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy I don't think there would be many users of the "minimal" package. So I've added the variable `isFullToolchain`, which is true by default. It allows you to exclude the extra packages.
