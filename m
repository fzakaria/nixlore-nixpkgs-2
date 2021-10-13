From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Wed, 13 Oct 2021 02:31:38 +0000
Message-ID: <140270.c941858394@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#issuecomment-941858394
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a discussion about this patch with some people today. It seems we all have a different understanding of what is the toolchain, what should be part of it and what should not. Most people will need these four packages, some people might not need them and others told me to add more packages. Many people have many different opinions about this.

However, I feel like people (including myself) are putting too much emotions into this and start overengineering the package, which adds just more maintenance overhead actually. Nobody likes maintenance overhead :)

I decided to close this pull request since this package should fulfill the usecase of everyone (hopefully) and thus it should serve as base. People who need these packages can just add them to their Nix shell, since they need one for other packages anyway. So why bother about these four packages?
