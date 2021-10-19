From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Tue, 19 Oct 2021 14:59:03 +0000
Message-ID: <142209.c946812048@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#issuecomment-946812048
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the failures we have now are `iolib`, `dbus`, and `nyxt`. Just at a glance it seems like `iolib` is the root cause and the others fail for depending on it.
