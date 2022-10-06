From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pkgsMusl.firefox: fix build
Date: Thu, 06 Oct 2022 18:40:14 +0000
Message-ID: <191060.c1270526994@nixpkgs.nixlore.dev>
In-Reply-To: <191060@nixpkgs.nixlore.dev>
References: <191060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191060#issuecomment-1270526994
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will mark this as ready once 

- the pkgsMusl.cargo fix has been merged
- and mimalloc upstream has either pushed a new release or stated that we should downgrade to 2.0.5 to work around the bugs in 2.0.6
