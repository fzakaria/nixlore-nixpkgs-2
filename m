From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK build broken referring to cairo-xlib under unknown circumstances
Date: Mon, 19 Apr 2021 01:46:07 +0000
Message-ID: <119841.c822113365@nixpkgs.nixlore.dev>
In-Reply-To: <119841@nixpkgs.nixlore.dev>
References: <119841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119841#issuecomment-822113365
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a minute, I just realized I'm using containers, and the other user is as well. 
Given the odd corner cases I've run into, I'm starting to think this is not a coincidence.

It _may_ be a coincidence, because I'm not 100% sure that the part of the build this happens in, involves the isContainer option set to true.

Edit: I was also pointed to https://github.com/guyonvarch/playos/commit/a9669ca0470f1653ea6b7173eb250db2f39dd3f3
