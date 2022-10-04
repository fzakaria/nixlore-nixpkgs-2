From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] lua: test the interpreter
Date: Tue, 04 Oct 2022 23:18:01 +0000
Message-ID: <177556.rc987404770@nixpkgs.nixlore.dev>
In-Reply-To: <177556.r1130714040@nixpkgs.nixlore.dev>
References: <177556@nixpkgs.nixlore.dev> <177556.r1130714040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177556#discussion_r987404770
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/assert.sh b/lib/tests/assert.sh
> @@ -0,0 +1,16 @@
> +# Always failing assertion with a message.

`lib/tests` is for code that supports the testing of `lib` itself. Please move this file near where it's used.
