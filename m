From: "acj" <acj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rbspy: init at 0.11.1
Date: Mon, 21 Feb 2022 13:05:47 +0000
Message-ID: <161209.c1046857656@nixpkgs.nixlore.dev>
In-Reply-To: <161209@nixpkgs.nixlore.dev>
References: <161209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161209#issuecomment-1046857656
X-GitHub-Login: acj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for working on this package. I can look into the test issue. Do you know what path(s) it's trying to create? (My guess is `~/.cache/rbspy/records`, which shouldn't be needed for the test itself.)
