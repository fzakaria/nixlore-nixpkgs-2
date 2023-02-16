From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Thu, 16 Feb 2023 12:37:27 +0000
Message-ID: <215316.c1433025058@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1433025058
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about using `stdenv.cc.isClang`?

edit: ah, if it's a noop, I guess we can just disable it unconditionally, yes. why is it a noop though?
