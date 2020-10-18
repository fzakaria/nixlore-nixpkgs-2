From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: init at 1.3.1
Date: Sun, 18 Oct 2020 17:41:28 +0000
Message-ID: <100912.c711324679@nixpkgs.nixlore.dev>
In-Reply-To: <100912@nixpkgs.nixlore.dev>
References: <100912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100912#issuecomment-711324679
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jtojnar that does get it to launch. Unfortunately it seems to suffer from the same instabilities as `epiphany` such as https://github.com/NixOS/nixpkgs/issues/32580. Using `WEBKIT_DISABLE_COMPOSITING_MODE=1` helps, but it is still fairly unusable. What is the best course of action? Leave this draft until those issues are resolved? Close this draft for now?
