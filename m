From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Mon, 07 Nov 2022 11:31:27 +0000
Message-ID: <199504.c1305472716@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1305472716
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about this more, to me two software want to set the same value.
Setting it to the maximum of both is what makes most sense here.
Happy to hear your thoughts though.
