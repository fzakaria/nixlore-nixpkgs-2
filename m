From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 20:51:23 +0000
Message-ID: <96191.c681117072@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681117072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A different alternative would be to use `client_body_temp_path` in `nginx.conf`, which sounds also reasonable.
