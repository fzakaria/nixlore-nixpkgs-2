From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codec2: 1.0.0 -> 1.0.1
Date: Thu, 21 Oct 2021 13:26:46 +0000
Message-ID: <142377.c948616728@nixpkgs.nixlore.dev>
In-Reply-To: <142377@nixpkgs.nixlore.dev>
References: <142377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142377#issuecomment-948616728
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell it breaks gnuradio-3.8.

I can confirm that it breaks gnuradio 3.8. Version 3.9 builds fine.

Would adding something like a `codec2_1_0_0` derivation be an adequate solution for this issue?
