From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-kingdoms: init at 0.5.0
Date: Sat, 15 Jul 2023 17:29:41 +0000
Message-ID: <240975.c1636833498@nixpkgs.nixlore.dev>
In-Reply-To: <240975@nixpkgs.nixlore.dev>
References: <240975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240975#issuecomment-1636833498
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres What is the benefit of using two expression files? Do you have an example?
Wouldn't it be enough to specify two licenses like this:
`license = with licenses; [ asl20 unfree ];`
