From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Thu, 12 Nov 2020 14:59:39 +0000
Message-ID: <101813.c726130776@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-726130776
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with unpatched fontconfig things started to work normally after I've removed `google-fonts` from my NixOS configuration. There are 22 more font packages installed, and only this one was driving emacs  mad. 

Maybe the number of fonts is the problem, as `google-fonts` contains ~2800 fonts, while other packages in my list only contribute ~1000.
