From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyqtwebengine: 5.15.0 -> 5.15.2
Date: Fri, 29 Jan 2021 09:53:52 +0000
Message-ID: <111131.c769702446@nixpkgs.nixlore.dev>
In-Reply-To: <111131@nixpkgs.nixlore.dev>
References: <111131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111131#issuecomment-769702446
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a comment to QtWebEngine that this package should be updated, too? Maybe we could also re-use the version or throw an assert if the versions do not match.

A comment would be enough: it's not a hard requirement. Given the libraries are developed by two independent entities they may not be released simultaneously and an assert in pyqtwebengine could slow the update of qtwebengine, possibly with important security fixes. So, probably not a good idea.
