From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Fri, 29 Nov 2024 13:21:16 +0000
Message-ID: <153343.c2507810440@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-2507810440
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alberand You probably need to override `SOURCE_DATE_EPOCH` to a fixed value, otherwise, because the last commit's time is currently used to compute it.
