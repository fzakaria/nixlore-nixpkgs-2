From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.35.3 -> 2.36.0
Date: Mon, 25 Apr 2022 17:10:46 +0000
Message-ID: <169223.c1108828927@nixpkgs.nixlore.dev>
In-Reply-To: <169223@nixpkgs.nixlore.dev>
References: <169223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169223#issuecomment-1108828927
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt @vcunat I created #170291 with the fix (add CoreServices framework). I didn’t add it to `callPackage` because I didn’t want to risk breaking anything since git is used in quite a few places with different git packages.
