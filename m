From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wafHook: use python3
Date: Mon, 23 Nov 2020 20:19:58 +0000
Message-ID: <104701.c732403765@nixpkgs.nixlore.dev>
In-Reply-To: <104701@nixpkgs.nixlore.dev>
References: <104701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104701#issuecomment-732403765
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps 'just' the update to python3 would already be a useful (though less ambitious) change?

What is it meant to achieve? You should already be able to add `(wafHook.override { python = python3; })` in your expressions.
