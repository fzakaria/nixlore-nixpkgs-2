From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Sun, 10 Jul 2022 11:53:48 +0000
Message-ID: <165183.c1179713751@nixpkgs.nixlore.dev>
In-Reply-To: <165183@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#issuecomment-1179713751
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi I don't remember exactly tbh, but probably because https://nominatim.org/release-docs/latest/appendix/Install-on-Ubuntu-20/ and https://github.com/mediagis/nominatim-docker use Postgres 12.

Anyway I think it shouldn't matter much unless you use Nominatim as a Postgres extension, which I haven't tried and probably is obsolete now with the ICU tokenizer.
