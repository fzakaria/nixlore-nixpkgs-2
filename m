From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: update eggs
Date: Tue, 25 Jul 2023 18:06:15 +0000
Message-ID: <244190.c1650303457@nixpkgs.nixlore.dev>
In-Reply-To: <244190@nixpkgs.nixlore.dev>
References: <244190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244190#issuecomment-1650303457
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as there'd be no need to use makeWrapper for compiled executables, right?

I have just published another cross compilation PR that gets rid of the current makeWrapper layer. But with the upcoming `withPackages` wrapper, I think we would still need to have at least one layer, as all the other ecosystems have that as well.
