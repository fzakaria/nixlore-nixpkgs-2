From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Sun, 21 Mar 2021 15:00:31 +0000
Message-ID: <116608.c803598239@nixpkgs.nixlore.dev>
In-Reply-To: <116608@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608#issuecomment-803598239
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conversation one may be interested in:
https://github.com/DISTRHO/DISTRHO-Ports/discussions/85
tldr: licence is GPLv3 only (for stuff that uses JUCE 6 at least), and fftw3f is going to be linked.

My main concern before was if JUCE and FFTW were incompatible, in terms of their licences, we couldn't use patchelf i believe, as it breaks the terms.
