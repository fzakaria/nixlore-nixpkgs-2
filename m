From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inconsolata: change source path for new google fonts
Date: Mon, 01 Feb 2021 18:19:28 +0000
Message-ID: <111556.c771057512@nixpkgs.nixlore.dev>
In-Reply-To: <111556@nixpkgs.nixlore.dev>
References: <111556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111556#issuecomment-771057512
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank for fixing this. This should probably have some sort of installCheckPhase to check for a few selected ttfs such as "Inconsolata-Bold.ttf", so we notice it breaks, because it "built" without error after the update of google-fonts.
