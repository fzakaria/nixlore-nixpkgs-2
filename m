From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk pulls in X11, even with environment.noXlibs
Date: Sun, 18 Oct 2020 19:03:38 +0000
Message-ID: <100997.c711383731@nixpkgs.nixlore.dev>
In-Reply-To: <100997@nixpkgs.nixlore.dev>
References: <100997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100997#issuecomment-711383731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see from the expression, pygobject is being pulled by dbus-python's `checkInputs`. Cairo is required by pygobject for technical reasons – actually, the version in #98316 will make the pycairo dependency optional.
