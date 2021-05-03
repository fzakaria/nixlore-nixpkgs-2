From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleport 6.1.2 -> 6.1.3 + patch
Date: Mon, 03 May 2021 11:16:32 +0000
Message-ID: <120740.c831194958@nixpkgs.nixlore.dev>
In-Reply-To: <120740@nixpkgs.nixlore.dev>
References: <120740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120740#issuecomment-831194958
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb @justinas I missed the #120224 so tagging you here 🙂 
So #118799 is the reason for the wrapper. And introducing the $client as a separate output removes the need for wrapper in $out.
Although the assumption now is the $out is used only on the server side and the $client is used only on the client side.
