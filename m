From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phog: init at 0.1.3
Date: Fri, 25 Aug 2023 01:39:14 +0000
Message-ID: <251249.c1692631281@nixpkgs.nixlore.dev>
In-Reply-To: <251249@nixpkgs.nixlore.dev>
References: <251249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251249#issuecomment-1692631281
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got access to a log:
```
phog: GLib-GIO-ERROR **: Setting schema 'org.mobian.phog' is not installed
```

compiling the schemas isn't enough. phog still needs to be told how to find them. maybe as easy as adding `wrapGAppsHook` to `nativeBuildInputs`, but probably needs the same external schemas that phosh uses too.
