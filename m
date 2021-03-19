From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow vim_configurable to disable X11
Date: Fri, 19 Mar 2021 07:19:14 +0000
Message-ID: <116716.c802612216@nixpkgs.nixlore.dev>
In-Reply-To: <116716@nixpkgs.nixlore.dev>
References: <116716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116716#issuecomment-802612216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. It would have been nice if these X dependencies would have been added to `buildInputs` only if `gui` is `"gtk2"` or `"gtk3"`.
