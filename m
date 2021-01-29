From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyqtwebengine: 5.15.0 -> 5.15.2
Date: Fri, 29 Jan 2021 12:25:05 +0000
Message-ID: <111131.c769775099@nixpkgs.nixlore.dev>
In-Reply-To: <111131@nixpkgs.nixlore.dev>
References: <111131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111131#issuecomment-769775099
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you probably know more than me: I should have said that using an older pyqtwebengine can cause issues.
The qutebrowser changelog mentions this:

> When QtWebEngine has been updated but PyQtWebEngine hasn't yet, the dark mode settings might stop working. As a (currently undocumented) escape hatch, this version adds a QUTE_DARKMODE_VARIANT=qt_515_2 environment variable which can be set to get the correct behavior in (transitive) situations like this.
