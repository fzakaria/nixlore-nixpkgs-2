From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtbase: add patch to fix handling of variable fonts
Date: Wed, 22 Mar 2023 15:36:06 +0000
Message-ID: <222311.c1479793493@nixpkgs.nixlore.dev>
In-Reply-To: <222311@nixpkgs.nixlore.dev>
References: <222311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222311#issuecomment-1479793493
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the patch was submitted to the Qt project 5 days ago at https://bugreports.qt.io/browse/QTBUG-111994 by a Fedora contributor. There seems to also be a issue with bold and other non-regular styles, https://bugreports.qt.io/browse/QTBUG-112136, which doesn't yet have a correct patch.
