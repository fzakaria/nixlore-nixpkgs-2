From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccls can't find standard headers
Date: Tue, 15 Jun 2021 12:53:17 +0000
Message-ID: <126936.c861472316@nixpkgs.nixlore.dev>
In-Reply-To: <126936@nixpkgs.nixlore.dev>
References: <126936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126936#issuecomment-861472316
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the detection of the resource dir at build time is incorrect. I tried to insert the correct path in the wrapper manually and that seems to work. The correct fix is should probably be in the configure phase instead.
