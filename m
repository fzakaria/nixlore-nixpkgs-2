From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Fri, 01 Oct 2021 21:33:13 +0000
Message-ID: <114419.c932589359@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-932589359
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been using it for the last few days with an increasing amount of bridges (now signal, telegram and whatsapp) and it works well.
It should have an entry in the next release notes and some documentation in the manual would of course be nice!

Also, I think adding `StateDirectoryMode = "0750"` to the service configs doesn’t harm.
