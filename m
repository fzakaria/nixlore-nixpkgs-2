From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Thu, 08 Apr 2021 17:37:09 +0000
Message-ID: <114051.c816011396@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-816011396
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without having looked into the derivation, I suspect the `PyQt5.sip` import error is due to a change in the naming of the sip module as of PyQt 5.11: It's now properly imported as just `sip`: https://www.riverbankcomputing.com/static/Docs/PyQt5/incompatibilities.html#pyqt-v5-11
