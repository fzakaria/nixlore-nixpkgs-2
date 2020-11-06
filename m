From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Fri, 06 Nov 2020 10:31:52 +0000
Message-ID: <99685.c723005934@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-723005934
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried to use gnuradio-with-packages but the modules are failing to import.

Thanks for the report @evrim. Could you please recheck now? Indeed I had a python path missing for the wrapper. it should not trigger for you a rebuild of the unwrapped derivation.
