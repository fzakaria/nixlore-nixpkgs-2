From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: Use objdump from environment when cross-building
Date: Mon, 31 Aug 2020 14:49:39 +0000
Message-ID: <96743.c683827656@nixpkgs.nixlore.dev>
In-Reply-To: <96743@nixpkgs.nixlore.dev>
References: <96743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96743#issuecomment-683827656
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose in this case applying this conditionally would be fine in which case that would be preferred. Maybe do include a comment this is especially needed for cross otherwise the next person may remove it again.
