From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Wed, 02 Feb 2022 00:13:21 +0000
Message-ID: <154158.c1027414759@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#issuecomment-1027414759
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Project ERROR: glibmm-2.4 development package not found```

The version of glibmm is your version of nixpkgs is 2.66.2 , could be causing a problem?

You could try changing the build and try building it against 2.66.2 or later... 2.4 is very very very very old.

If not maybe upstream could bump it up?
