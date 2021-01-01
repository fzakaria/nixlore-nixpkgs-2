From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Fri, 01 Jan 2021 22:34:54 +0000
Message-ID: <107871.c753397810@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871#issuecomment-753397810
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:blush: That's very kind of you. Let's say that I went enough times through quoting hell that I now know my path through that hell. :-) Also I never worked with arrays in bash. In line 124, is there a particular reason why you don't use `-n` or `-z`? Generally, this seems like the safer path (though in this case it doesn't matter). On line 73, in the comment, you have a double "if".

Thank you for your work on #60416!
