From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix gcc-11 build by disabling a warning
Date: Fri, 17 Sep 2021 18:56:33 +0000
Message-ID: <138202.c922012729@nixpkgs.nixlore.dev>
In-Reply-To: <138202@nixpkgs.nixlore.dev>
References: <138202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138202#issuecomment-922012729
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't be so confident about disabling `-Werror`. This can throw up notices of subtle e.g. security problems, and the developer turned it on for a reason.
