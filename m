From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Mon, 31 Jan 2022 21:47:58 +0000
Message-ID: <157251.c1026245014@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#issuecomment-1026245014
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobneufeld  Yeah, their docs are not very descriptive either. Maybe it's best if we base the binary out of on of the Arch recipes instead of App Image. As far as I know, the app image should be plug and play, with all needed dependencies out of the box, which doesn't seem to be the case/ Another alternative is to try to pack the Flatpak.

Maybe we could open a feature request for a nixpkgs recipe, linking to this PR and see if they give us any tips?
