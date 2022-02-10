From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib Qt backend does not work on Wayland
Date: Thu, 10 Feb 2022 21:10:49 +0000
Message-ID: <158806.c1035521397@nixpkgs.nixlore.dev>
In-Reply-To: <158806@nixpkgs.nixlore.dev>
References: <158806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158806#issuecomment-1035521397
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about implementing https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh in python and putting it in the pyqt5 module. This would act only for use of pyqt5 as a library in a development environment. The applications would need to be wrapped to "freeze" the paths.
