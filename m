From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: use full path of output in the scripts
Date: Wed, 19 Apr 2023 12:03:03 +0000
Message-ID: <226847.c1514612298@nixpkgs.nixlore.dev>
In-Reply-To: <226847@nixpkgs.nixlore.dev>
References: <226847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226847#issuecomment-1514612298
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to have this here, better off in an overlay.

Already looks like there is one incorrect replacement in the fish script, these scripts would need to be checked on every version bump to ensure that they don't break. Don't think it's worth the hassle for a minority use case.
