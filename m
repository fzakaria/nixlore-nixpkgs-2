From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp4v2: 4.1.3 -> 4.1.5
Date: Sat, 12 Dec 2020 16:29:46 +0000
Message-ID: <106719.c743780269@nixpkgs.nixlore.dev>
In-Reply-To: <106719@nixpkgs.nixlore.dev>
References: <106719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106719#issuecomment-743780269
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>try to add split outputs to the package:

Sure, I added `outputs = [ "out" "dev" "lib" ];` because `doc` doesn't seem to work

@GrahamcOfBorg build faac
