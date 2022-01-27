From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Thu, 27 Jan 2022 07:15:30 +0000
Message-ID: <156822.rc793308593@nixpkgs.nixlore.dev>
In-Reply-To: <156822.rc793164818@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev> <156822.rc793164818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#discussion_r793308593
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -38,6 +35,12 @@ static char *wrapper_debug = "WRAPPER_DEBUG";
>  #define LE32_TO_H(x) (x)
>  #endif
>  
> +static noreturn void assert_failure(const char *assertion) {

That's fair. Fixed.
