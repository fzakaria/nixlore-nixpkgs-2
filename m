From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyqt5_sip: init at 12.9.1
Date: Tue, 15 Feb 2022 10:55:39 +0000
Message-ID: <160125.c1040131536@nixpkgs.nixlore.dev>
In-Reply-To: <160125@nixpkgs.nixlore.dev>
References: <160125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160125#issuecomment-1040131536
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @svanderburg not me.

pyqt5 is pretty much broken without it. It requires it for operation, as it's using this to bind to the qt libs: https://www.riverbankcomputing.com/software/sip/intro
