From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Wed, 13 Jan 2021 07:07:09 +0000
Message-ID: <108617.c759252283@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-759252283
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like quite the journey you had ...

I know that the CPAN stuff in slimserver was quite a bit annoying when initially packing slimserver. Today, we mostly use the libraries from nixpkgs itself and remove most dependencies from the bundled CPAN folder. Maybe some CPAN library in nixpkgs is too old and missing some modules?
