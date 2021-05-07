From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Fri, 07 May 2021 08:28:56 +0000
Message-ID: <121058.r654209772@nixpkgs.nixlore.dev>
In-Reply-To: <121058@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#pullrequestreview-654209772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

One final thing: We shold run tests if possible. For `rtorrent-jesec`, `checkInputs = [ gtest ]` and `doCheck = true` are sufficient.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
