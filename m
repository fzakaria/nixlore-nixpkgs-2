From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Sat, 10 Sep 2022 21:38:34 +0000
Message-ID: <190548.c1242808444@nixpkgs.nixlore.dev>
In-Reply-To: <190548@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#issuecomment-1242808444
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting kfiz (2022-09-10 22:00:21)
> I'm pretty sure that this will not work for darwin due to SDK
> incompatibilities. The currently used default SDK is quite old and I
> already stumbled across incompatible SDKs at mongoldb v5. So I would
> suggest tagging this accordingly.

I've just restricted `meta.platforms` to Linux for v6.0.
I do not have the machines to test on Darwin and the CI seems to skip
building this package under the SSPL…
