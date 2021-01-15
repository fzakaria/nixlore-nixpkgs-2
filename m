From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: about:crashes don't work
Date: Fri, 15 Jan 2021 16:56:42 +0000
Message-ID: <107889.c761058792@nixpkgs.nixlore.dev>
In-Reply-To: <107889@nixpkgs.nixlore.dev>
References: <107889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107889#issuecomment-761058792
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the definition quickly, I'd try `(wrapFirefox (firefox-unwrapped.override { crashreporterSupport = true; }) { })`
