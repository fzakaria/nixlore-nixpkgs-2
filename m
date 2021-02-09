From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: clean up plugin related code
Date: Tue, 09 Feb 2021 18:37:08 +0000
Message-ID: <112491.c776151618@nixpkgs.nixlore.dev>
In-Reply-To: <112491@nixpkgs.nixlore.dev>
References: <112491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112491#issuecomment-776151618
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the nix language have something like `assert` with customizable error message?
> I searched for something like that, but couldn't find anything..

Did you try 'if cond then throw "msg" else thing'?
