From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Wed, 22 Sep 2021 08:44:36 +0000
Message-ID: <138844.c924715517@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-924715517
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if related, but the discourse `preStart` script is insanely resource intensive: it seems to be doing an initialisation of sorts, the kind that I'd expect on the first run, but it does it every time the service is (re)started.
Is this intentional?
