From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 04 Aug 2020 10:02:52 +0000
Message-ID: <94073.c668505612@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668505612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the log #94282, it seems there has been a backwards incompatibility after all. I missed that [the newly added `<description>` element](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/2bd559f75d76b514f789e32c5cc9643fd7c1e9a2) can contain a `domain` attribute. Will need to see if this is the same issue.
