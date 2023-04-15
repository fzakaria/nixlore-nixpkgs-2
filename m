From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sat, 15 Apr 2023 17:30:13 +0000
Message-ID: <226300.c1509901137@nixpkgs.nixlore.dev>
In-Reply-To: <226300@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#issuecomment-1509901137
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good to me:

```
gr-osmosdr 0.2.0.0 (0.2.0) gnuradio 3.10.6.0
built-in source types: file rtl rtl_tcp uhd hackrf bladerf rfspace airspy soapy redpitaya
gr-osmosdr 0.2.0.0 (0.2.0) gnuradio 3.10.6.0
```

Marking PR as ready for review, though we definitely need to think about the idea of propagating the buildInputs that are common in all packages built by `gnuradio.mkDerivation`.
