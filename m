From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 12 Jan 2023 19:21:44 +0000
Message-ID: <192086.c1380898737@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1380898737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem arises when a program tries to save/show its path to be restarted later

That is also a problem currently, and will continue to be a problem with wrappers no matter what naming scheme we choose.
