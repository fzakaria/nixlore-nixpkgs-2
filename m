From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Thu, 26 Nov 2020 11:24:48 +0000
Message-ID: <104159.c734242439@nixpkgs.nixlore.dev>
In-Reply-To: <104159@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#issuecomment-734242439
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to leave them for now, just make sure that the php80 attribute builds with the default set. Then we can test things more and easier when it's cached.

json seems excluded from your default list of extensions, howcome? Is it builtin now or some other reason?
