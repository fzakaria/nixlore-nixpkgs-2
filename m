From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: unconditionally build with dsearch lookups enabled
Date: Sun, 01 Nov 2020 17:23:03 +0000
Message-ID: <102217.c720122376@nixpkgs.nixlore.dev>
In-Reply-To: <102217@nixpkgs.nixlore.dev>
References: <102217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102217#issuecomment-720122376
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no reason not to build it in and it's a standard feature in other distributions

I guess the only reason not to built it is that you're not using this feature, which e.g. @dasJ and I aren't.

@pkern Is there any kind of useful "standard exim featureset" defined anywhere? I know distributions like debian or suse ship very complex exim configs, which I'm sure require all kinds of features, but I don't think that is something we want to start doing.
