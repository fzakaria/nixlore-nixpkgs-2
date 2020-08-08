From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Sat, 08 Aug 2020 12:44:02 +0000
Message-ID: <94930.c670924922@nixpkgs.nixlore.dev>
In-Reply-To: <94930@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#issuecomment-670924922
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding scikit-odes' failure in tests - perhaps we should disable it for Python2 interpreters?

@doronbehar Agreed but I don't know how to do this. If I look in `scikits-odes/default.nix` I see nothing that specifies the version of python to use (or not use).
