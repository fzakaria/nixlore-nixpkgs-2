From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document interaction between `initialPassword` and `initialHashedPassword`
Date: Thu, 06 Jan 2022 17:31:16 +0000
Message-ID: <153083.c1006772726@nixpkgs.nixlore.dev>
In-Reply-To: <153083@nixpkgs.nixlore.dev>
References: <153083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153083#issuecomment-1006772726
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The docs should mention the ability to set the password to "!"

The idea was that `!` and `!!` are deprecated and only kept for backward compatibility (basically not locking people out their computer). I would not document at all, if possible, or encourage to use `null` instead.
