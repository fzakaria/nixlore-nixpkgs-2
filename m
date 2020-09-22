From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some cursor themes contain empty cursor files (numix-cursor-theme, capitaine-cursors)
Date: Tue, 22 Sep 2020 17:51:32 +0000
Message-ID: <98481.c696879873@nixpkgs.nixlore.dev>
In-Reply-To: <98481@nixpkgs.nixlore.dev>
References: <98481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98481#issuecomment-696879873
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that https://gitlab.com/inkscape/inkscape/-/merge_requests/2056 did not re-introduce all of the legacy flags – it does not support using long options without equal sign and the short aliases.

I would suggest either patching the [build script](https://github.com/numixproject/numix-cursor-theme/blob/dd4fe40e7b1eb0308c577ea406360c083f12b8ac/build.sh#L53) as described in https://github.com/NixOS/nixpkgs/issues/86930 or adding the other legacy options to Inkscape.
