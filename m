From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: df location
Date: Wed, 27 Nov 2024 23:14:50 +0000
Message-ID: <99387.c2504963838@nixpkgs.nixlore.dev>
In-Reply-To: <99387@nixpkgs.nixlore.dev>
References: <99387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99387#issuecomment-2504963838
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see that OTP 27.1.2 is packaged and contains a fix for this: https://github.com/erlang/otp/blob/44ffe8811dfcf3d2fe04d530c6e8fac5ca384e02/lib/os_mon/src/disksup.erl#L441

In any case, I'd argue this is a problem needs to be followed up with OTP and probably not nixpkgs.
