From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 21:41:19 +0000
Message-ID: <154013.c1008159323@nixpkgs.nixlore.dev>
In-Reply-To: <154013@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#issuecomment-1008159323
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Thanks for the great review! I addressed all listed issues. `systemd-creds` approach is much cleaner than what I used to implement for various services using `preStart` like here; thanks :)

I've also added some hardening.
