From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Add `ninja` as a `propagatedBuildInputs`
Date: Thu, 08 Jul 2021 21:01:43 +0000
Message-ID: <129679.c876743128@nixpkgs.nixlore.dev>
In-Reply-To: <129679@nixpkgs.nixlore.dev>
References: <129679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129679#issuecomment-876743128
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I do agree with @jtojnar. In most cases, it pretty trivial to just say `nativeBuildInputs = [ meson ninja ];`. And it avoids the cases in which ninja isn't needed, or ninja needs to be overriden.
