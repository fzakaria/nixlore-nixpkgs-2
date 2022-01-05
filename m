From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_68: drop
Date: Wed, 05 Jan 2022 00:13:59 +0000
Message-ID: <153451.c1005270351@nixpkgs.nixlore.dev>
In-Reply-To: <153451@nixpkgs.nixlore.dev>
References: <153451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153451#issuecomment-1005270351
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libproxy does not support spidermonkey other than 68. It builds with a different version because the cmake flag is broken and pacrunner_mozjs is not built: https://github.com/libproxy/libproxy/issues/153
