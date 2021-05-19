From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime conflict for libpng in ROOT 6.22.08
Date: Wed, 19 May 2021 22:57:29 +0000
Message-ID: <123408.c844551934@nixpkgs.nixlore.dev>
In-Reply-To: <123408@nixpkgs.nixlore.dev>
References: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408#issuecomment-844551934
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this is a very old "problem" then. I guess previously `libAfterImage` was not used as a build input so that we never noticed this.
