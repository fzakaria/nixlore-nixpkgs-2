From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering issues with anki/anki-bin
Date: Fri, 23 Jul 2021 10:31:09 +0000
Message-ID: <131063.c885548058@nixpkgs.nixlore.dev>
In-Reply-To: <131063@nixpkgs.nixlore.dev>
References: <131063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131063#issuecomment-885548058
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to #131074. I see that `anki` has a dependency on `pyqtwebengine` so maybe this is already fixed by #131121 (not sure if there's a Hydra build to test yet)?
