From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma on wayland apps doesn't work properly
Date: Fri, 22 Jan 2021 18:10:36 +0000
Message-ID: <107595.c765594519@nixpkgs.nixlore.dev>
In-Reply-To: <107595@nixpkgs.nixlore.dev>
References: <107595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107595#issuecomment-765594519
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for permissions issue: https://gist.github.com/CertainLach/93196d19b5f2f13ffc829a53d75e2b2c

Warning: after adding this patch to kwin, security features of wayland will be disabled, so this workaround shouldn't be included in NixOS
