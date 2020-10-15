From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: add xdg_utils to PATH
Date: Thu, 15 Oct 2020 17:47:54 +0000
Message-ID: <100560.c709488129@nixpkgs.nixlore.dev>
In-Reply-To: <100560@nixpkgs.nixlore.dev>
References: <100560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100560#issuecomment-709488129
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It may help with https://discourse.nixos.org/t/no-sso-in-zoom-unless-firefox-is-installed/9453
> 
> So we are not sure if it fixes the issue?

Honestly, I have no idea, I don't use zoom myself. I'm doing this because https://github.com/qt/qtbase/blob/871392790eafdd22521367ba485da5c10e9bb0db/src/gui/platform/unix/qgenericunixservices.cpp#L126 suggests it may help. Qt tries `xdg-open` first before it uses really weird fallback code.

The error message "Unable to detect a web browser to launch" comes from Qt according to web search.
