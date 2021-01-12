From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc_multi build input ignored
Date: Tue, 12 Jan 2021 18:08:05 +0000
Message-ID: <107504.c758839723@nixpkgs.nixlore.dev>
In-Reply-To: <107504@nixpkgs.nixlore.dev>
References: <107504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107504#issuecomment-758839723
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Julow Good point. Do you think `mkShell.override { stdenv = stdenvNoCC; }` would help with your case?
