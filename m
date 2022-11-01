From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Tue, 01 Nov 2022 23:31:35 +0000
Message-ID: <199033.c1299355138@nixpkgs.nixlore.dev>
In-Reply-To: <199033@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#issuecomment-1299355138
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh of course, I suppose you can configure a vhost with port 80 and port 443 with no SSL enforcement 😅 that didn't even come to mind as a valid configuration since I've been so used to HTTPS at this point. Yeah, this needs to stay. Sorry for the confusion.
