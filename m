From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fail since 20.09
Date: Mon, 23 Nov 2020 09:27:19 +0000
Message-ID: <102256.c732037143@nixpkgs.nixlore.dev>
In-Reply-To: <102256@nixpkgs.nixlore.dev>
References: <102256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102256#issuecomment-732037143
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's only about KWallet.. I'm using pass and pass_secret_service instead. It has worked with NetworkManager before but now I'm getting the error mentioned in the original post.

I tested that `seahorse` can access my password collection via secret service just fine. Also, pass works fine. So, for some reason, NetworkManager isn't able to read the passwords. It is possible that it's just something wrong in my system configuration, but as there was this issue open too, I thought there might be some common non-kwallet related issue.

EDIT: I'm not sure how to debug this, so any tips are welcome...
