From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pleroma: fix release cookie generator
Date: Fri, 06 May 2022 17:01:04 +0000
Message-ID: <171831.c1119817275@nixpkgs.nixlore.dev>
In-Reply-To: <171831@nixpkgs.nixlore.dev>
References: <171831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171831#issuecomment-1119817275
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does nothing since the cookie value is the string "/var/lib/pleroma/.cookie", not the file's contents.
Is this actually a security issue though? How would one connect to the pleroma instance with the known cookie value?
