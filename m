From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Wed, 14 Apr 2021 01:05:10 +0000
Message-ID: <107241.c819148807@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-819148807
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh never mind, I think I understand how using wrapCC, things are made to not depend on exactly the things that would cause infinite loops. That still leaves the question of why is there an infinite loop in this case, though
