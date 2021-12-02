From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically generate completion for haskell packages with optparse-applicative
Date: Thu, 02 Dec 2021 23:46:32 +0000
Message-ID: <147722.c985092663@nixpkgs.nixlore.dev>
In-Reply-To: <147722@nixpkgs.nixlore.dev>
References: <147722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147722#issuecomment-985092663
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know, that we already have a wrapper that generates the completions?
The only thing we don‘t have is autodetection for using that wrapper. Considering that the wrapper can fail, I don‘t think enabling it for everything which has an optparse-applicative dependency is a wise idea.
