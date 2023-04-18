From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 112.0+ crashes on Wayland with scaling
Date: Tue, 18 Apr 2023 22:17:49 +0000
Message-ID: <226539.c1513858070@nixpkgs.nixlore.dev>
In-Reply-To: <226539@nixpkgs.nixlore.dev>
References: <226539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226539#issuecomment-1513858070
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crashes looks similar because they are both wayland errors that end up in the crash handler, but the crashes in the original issue won't be fixed by those patches.

EDIT: actually https://hg.mozilla.org/integration/autoland/rev/ddba22b4de24 might stop these crashes, but I don't know if firefox can recover from a broken wayland client connection
