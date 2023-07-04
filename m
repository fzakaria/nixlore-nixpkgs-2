From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `stdenv` setup time (SOURCE_DATE_EPOCH) use POSIX compliant ref
Date: Tue, 04 Jul 2023 18:58:42 +0000
Message-ID: <241522.c1620626474@nixpkgs.nixlore.dev>
In-Reply-To: <241522@nixpkgs.nixlore.dev>
References: <241522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241522#issuecomment-1620626474
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is important that the interpretation of time names and seconds since the Epoch values be consistent across conforming systems. That is, it is important that all conforming systems interpret " 536457599 seconds since the Epoch" as 59 seconds, 59 minutes, 23 hours 31 December 1986 , regardless of the accuracy ~ [IEEE Std 1003.1-1988](https://nvlpubs.nist.gov/nistpubs/Legacy/FIPS/fipspub151-1.pdf)[1](https://github.com/NixOS/nixpkgs/issues/241522#user-content-fn-1-dd278a09e807c681ee66b5d39eadf9fc)

this just means
536457599 seconds since the Epoch == 59 seconds, 59 minutes, 23 hours 31 December 1986
so not related to SOURCE_DATE_EPOCH. We're not interpreting epoch values
