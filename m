From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Sat, 27 Jan 2024 15:17:51 +0000
Message-ID: <187308.c1913184540@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1913184540
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The impure behaviour seems to be a workaround for an older bug: https://github.com/NixOS/nixpkgs/issues/6860

Since this makes the correct operation of the nixpkgs packages dependent on the operating environment, I would suggest to depend on an `alsa-lib` that provides a correct plugin directory in the first place (implemented in https://github.com/NixOS/nixpkgs/pull/277180).
