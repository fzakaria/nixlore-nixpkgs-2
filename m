From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa has a huge amount of dependants
Date: Fri, 03 Mar 2023 18:04:58 +0000
Message-ID: <218232.c1453902958@nixpkgs.nixlore.dev>
In-Reply-To: <218232@nixpkgs.nixlore.dev>
References: <218232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218232#issuecomment-1453902958
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I list patch versions is that we bump i.e. 22.3.5 -> 22.3.6 quite regularly but wouldn't want to upgrade libgbm to 22.3.6 at the same time.

I agree that we shouldn't keep a lot of them but they don't really hurt either IMO. I think keeping the current + previous/next 1 or 2 would be a good policy IMO.
