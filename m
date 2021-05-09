From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: some http3 module fixes
Date: Sun, 09 May 2021 16:12:00 +0000
Message-ID: <121880.c835836347@nixpkgs.nixlore.dev>
In-Reply-To: <121880@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880#issuecomment-835836347
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. It's only possible to have one virtual server listening with reuseport. Creating multiple fails. https://trac.nginx.org/nginx/ticket/2179
