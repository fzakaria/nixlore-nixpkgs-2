From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 19:40:12 +0000
Message-ID: <201859.c1328324449@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328324449
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should deprecate it instead of trying to provide any level of life support. We won't be able to keep up properly anyway. If resholve is the final big blocker, then we can keep it as an implementation detail of resholve.

(but also, I would argue _against_ backporting this to 22.11 - there's definitely people running this in production with similar or higher complexity than resholve, so a full release cycle of advance warning sounds appropriate)
