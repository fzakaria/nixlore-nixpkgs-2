From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.59.0 -> 0.59.1
Date: Tue, 23 Aug 2022 20:18:53 +0000
Message-ID: <187916.c1224807491@nixpkgs.nixlore.dev>
In-Reply-To: <187916@nixpkgs.nixlore.dev>
References: <187916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187916#issuecomment-1224807491
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching the issue. I added `glib-networking` as a `buildInput` and the new widget does work with `https://google.com` now.
