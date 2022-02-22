From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Tue, 22 Feb 2022 17:00:24 +0000
Message-ID: <135607.c1048011295@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-1048011295
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an approach that's more in line with wxPython phoenix's apparently intended usage is to have the wxPython package expose the wxwidgets it was built with (the one they bundle in their source)
and then use that wxwidgets everywhere `wxPython` and `wxGTK` are used together (just `kicad` and `grass`?)
but that would bring the amount of packages that provide a wxwidgets output to 7

edit: it was mentioned above that
> the updated wxPython package no longer exposes the underlying wxGTK.

which would mean this is indeed not an option...
