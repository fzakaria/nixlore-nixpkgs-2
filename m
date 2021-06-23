From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Wed, 23 Jun 2021 22:46:01 +0000
Message-ID: <127863.c867207818@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867207818
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hidapi is not the same as hid.
> At least not for Python Package Index.

No, but they both seem to rely on C libraries, as does pyusb

I'm not familiar with python though, so I do not know how the library search happens. Is there an environment variable to set to include `libhid` in a search path?
