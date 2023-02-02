From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: prepend added flags
Date: Thu, 02 Feb 2023 12:51:48 +0000
Message-ID: <207294.c1413696063@nixpkgs.nixlore.dev>
In-Reply-To: <207294@nixpkgs.nixlore.dev>
References: <207294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207294#issuecomment-1413696063
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the author of the original `addFlags` mechanism, I think this change should be fine to backport — perhaps important to note that `addFlags` is only used with static builds. But if it's of unclear impact it's the release managers' call, not mine. :)
