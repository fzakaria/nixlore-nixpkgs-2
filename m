From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.9.0 -> 2.10.1
Date: Wed, 11 May 2022 09:01:59 +0000
Message-ID: <172404.c1123395249@nixpkgs.nixlore.dev>
In-Reply-To: <172404@nixpkgs.nixlore.dev>
References: <172404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172404#issuecomment-1123395249
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody restarted the gh build in the meantime and the URL changed... It was an error ending with `note: module requires Go 1.18`, with a line of random characters before that. I'd expect that failure to be reproducible, given https://github.com/cli/cli/blob/v2.10.1/go.mod#L3 and we're still defaulting to go 1.17.
