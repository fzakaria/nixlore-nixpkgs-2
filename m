From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: require vendorSha256 to be set in packages
Date: Thu, 04 Jun 2020 04:34:18 +0000
Message-ID: <89454.c638596629@nixpkgs.nixlore.dev>
In-Reply-To: <89454@nixpkgs.nixlore.dev>
References: <89454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89454#issuecomment-638596629
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why we want this - the default behavior here is sane and correct :)

Then we should be removing `vendorSha256 = null;` from packages and docs?

I don't see why we have implicit and explicit method for the same thing?
