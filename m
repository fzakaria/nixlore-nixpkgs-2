From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mednaffe: small fixup
Date: Wed, 20 Jan 2021 16:01:35 +0000
Message-ID: <110165.c763733751@nixpkgs.nixlore.dev>
In-Reply-To: <110165@nixpkgs.nixlore.dev>
References: <110165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110165#issuecomment-763733751
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fix :-) I just tested it here and confirm that it works. (However, I should confess that it also worked before. :-) Do you know why?)

I noticed that mednaffe complains about a missing icon: `Could not find the icon 'list-remove-symbolic-ltr'. The 'hicolor' theme was not found either, perhaps you need to install it.` Should we add `hicolor-icon-theme` to the buildInputs? (I'm not familiar with gtk packaging.)
