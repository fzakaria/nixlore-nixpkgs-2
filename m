From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib Qt backend does not work on Wayland
Date: Fri, 11 Feb 2022 01:31:48 +0000
Message-ID: <158806.c1035704140@nixpkgs.nixlore.dev>
In-Reply-To: <158806@nixpkgs.nixlore.dev>
References: <158806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158806#issuecomment-1035704140
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we plug the `QT_PLUGIN_PATH` setting into `qtbase` as a setup-hook?
