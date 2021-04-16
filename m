From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer doesn't build on latest unstable
Date: Fri, 16 Apr 2021 18:55:38 +0000
Message-ID: <119591.c821477026@nixpkgs.nixlore.dev>
In-Reply-To: <119591@nixpkgs.nixlore.dev>
References: <119591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119591#issuecomment-821477026
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`8dbc855b491f4050a8bbde0789949d52fb9082fe` is the first bad commit, bumping cacert from 3.60 to 3.63. I'll try reverting it and see if that fixes the issue.
