From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.elementary-files: 6.0.4 -> 6.1.0
Date: Tue, 30 Nov 2021 07:56:22 +0000
Message-ID: <147963.c982373243@nixpkgs.nixlore.dev>
In-Reply-To: <147963@nixpkgs.nixlore.dev>
References: <147963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147963#issuecomment-982373243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was there for the GTK module replacing the file chooser since modules are libraries that was loaded and could not be wrapped. The portal is an executable so wrappers should be enough.
