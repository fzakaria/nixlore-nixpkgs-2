From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Mon, 21 Aug 2023 16:07:50 +0000
Message-ID: <217768.c1686614083@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1686614083
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it looks pretty good! I have some minor nitpicks that probably aren't worth discussing. But what's the strategy behind splitting `nativeBuildInputs` and `buildInputs` in the devShell examples? Doesn't it make better sense to have them all as `nativeBuildInputs` since we're building a dev environment?
