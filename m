From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] firefox fails to build (seemingly after rust-1.56 update)
Date: Thu, 04 Nov 2021 23:54:30 +0000
Message-ID: <144670.c961520973@nixpkgs.nixlore.dev>
In-Reply-To: <144670@nixpkgs.nixlore.dev>
References: <144670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-961520973
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolled back locally 6594da569b741ebce4598177050cbcf9f6aacd7c `rustc: 1.55.0 -> 1.56.0` (and fixed minor conflict). That made `firefox-94` building again for me.
