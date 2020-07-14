From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2: parameterized systemd executable
Date: Tue, 14 Jul 2020 12:34:10 +0000
Message-ID: <93110.c658153417@nixpkgs.nixlore.dev>
In-Reply-To: <93110@nixpkgs.nixlore.dev>
References: <93110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93110#issuecomment-658153417
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, in this case, the fragment would be written to a wrapper script which would still be `exec`'d the same way. Not a shell fragment. It does look like a shell fragment, but only because Git strips lines that start with a `#` and my shebang was eaten.
