From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix Qt version number in cmake
Date: Wed, 31 Mar 2021 11:27:30 +0000
Message-ID: <118084.c810990565@nixpkgs.nixlore.dev>
In-Reply-To: <118084@nixpkgs.nixlore.dev>
References: <118084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118084#issuecomment-810990565
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, apparently the files are moved to the `dev` out later, so in the post install `$out` should be used instead.
The version was also wrong because it includes the short revision. I should have fixed both issues, now.
