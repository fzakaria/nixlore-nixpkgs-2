From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: myq component missing `python-myq` package is just renamed `pymyq`
Date: Tue, 10 Oct 2023 03:25:32 +0000
Message-ID: <260118.c1754291466@nixpkgs.nixlore.dev>
In-Reply-To: <260118@nixpkgs.nixlore.dev>
References: <260118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260118#issuecomment-1754291466
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that merely setting `services.home-assistant.extraPackages = ps: [ ps.pymyq ]` restores the `myq` component's functionality.
