From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterx: init at 0.0.1
Date: Sat, 08 Apr 2023 12:38:06 +0000
Message-ID: <224645.c1500883534@nixpkgs.nixlore.dev>
In-Reply-To: <224645@nixpkgs.nixlore.dev>
References: <224645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224645#issuecomment-1500883534
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automatic update process work quite well in most cases, till it breaks :-)

So far, I haven't spent much thoughts on the update feature. Disabling/patching it would definitely improve the user experience as the feature is not working. At the other hand it doesn't break the installation or a like, simple spit out a error message or says that you are good go (e.g, `[INF] naabu is already updated to latest version`). Also, @r-ryantm and myself make sure that we ship updates in a timely manner, if possible. Thus, users should not be tempted to use `--update` at least on `unstable`. Looks different on stable releases, though.

My expectation is that users know to some extent what's the difference is between installing a tool manually and using a package manager. Especially about the implications that come with mixing package sources.

I'm happy to remove `--update` if the common consent is that every kind of update feature should be patched out.
