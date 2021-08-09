From: "jtanguy" <jtanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow users to set the path to store yubikey challenge file
Date: Mon, 09 Aug 2021 13:19:02 +0000
Message-ID: <130429.c895215876@nixpkgs.nixlore.dev>
In-Reply-To: <130429@nixpkgs.nixlore.dev>
References: <130429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130429#issuecomment-895215876
X-GitHub-Login: jtanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the actual type does not fit the description, i.e. it should be `types.nullOr types.path`. I cannot build without a path in my config
